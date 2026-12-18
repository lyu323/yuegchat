# -*- coding: utf-8 -*-
"""在**反编译出的 smali 源码**层面修改 YUegChat（CI 中调用）。

用法： python3 patch/smali_patch.py <smali_dir> <crashcatcher_smali_dir>

改动全部是文本级，可读、可 review，不再依赖 dex 字节等长补丁：
  App.onCreate          → 调 CrashCatcher.install(this) 抓未捕获异常
  HomeActivity.onCreate → catch 分支调 CrashCatcher.log(this, e) 记录被吞掉的异常
                          两处 finish() 改成 nop，保证异常时不退出
  SessionManager        → isLoggedIn 默认 true；账号/用户名默认 teg00000000
  CryptoUtils           → 默认密钥常量化，消除 masterKey 为 null 的崩溃
  并合并 CrashCatcher.smali / CrashCatcher$1.smali 进主 smali 目录
"""
import os, sys, re, shutil

SM = sys.argv[1]
CC = sys.argv[2]
assert os.path.isdir(SM) and os.path.isdir(CC)

def read(rel):
    return open(os.path.join(SM, rel), encoding='utf8').read()
def write(rel, s):
    open(os.path.join(SM, rel), 'w', encoding='utf8').write(s)
def find(rel):
    p = os.path.join(SM, rel)
    return p if os.path.exists(p) else None

changes = []

# ---------- 0. 合并 CrashCatcher 的 smali ----------
for root, _, files in os.walk(CC):
    for f in sorted(files):
        if f.endswith('.smali') and 'CrashCatcher' in f:
            rel = os.path.relpath(os.path.join(root, f), CC)
            dstp = os.path.join(SM, rel)
            os.makedirs(os.path.dirname(dstp), exist_ok=True)
            shutil.copyfile(os.path.join(root, f), dstp)
            changes.append('合并 ' + rel)
assert os.path.exists(os.path.join(SM, 'com', 'yuegchat', 'app', 'CrashCatcher.smali'))

# ---------- 1. App.onCreate 安装崩溃捕获 ----------
p = find(os.path.join('com', 'yuegchat', 'app', 'App.smali'))
assert p, 'App.smali 不存在'
s = read(os.path.join('com', 'yuegchat', 'app', 'App.smali'))
anchor = '    invoke-super {p0}, Landroid/app/Application;->onCreate()V'
assert anchor in s, 'App.onCreate anchor 未找到'
hook = '    invoke-static {p0}, Lcom/yuegchat/app/CrashCatcher;->install(Landroid/content/Context;)V'
if hook not in s:
    s = s.replace(anchor, anchor + '\n' + hook, 1)
    changes.append('App.onCreate → CrashCatcher.install')
write(os.path.join('com', 'yuegchat', 'app', 'App.smali'), s)

# ---------- 2. HomeActivity.onCreate ----------
rel = os.path.join('com', 'yuegchat', 'app', 'activities', 'HomeActivity.smali')
p = find(rel); assert p, 'HomeActivity.smali 不存在'
s = read(rel)
# 2a. 在 catch 分支的 Toast 文案前插 CrashCatcher.mark(this)（只用 p0，不占 locals）
anchor = re.search(r'^(\s*)const-string\s+\w+,\s*"[^"]*\\u52a0\\u8f7d\\u5931\\u8d25[^"]*"\s*$', s, re.M)
assert anchor, '未找到 catch 分支的「加载失败」文案锚点'
if anchor:
    hook = anchor.group(1) + 'invoke-static {p0}, Lcom/yuegchat/app/CrashCatcher;->mark(Landroid/content/Context;)V'
    if 'CrashCatcher;->mark' not in s:
        s = s[:anchor.start()] + hook + '\n' + s[anchor.start():]
        changes.append('HomeActivity catch → CrashCatcher.mark (稳定锚点)')
# 2b. 两处 finish() → nop
fin = '    invoke-virtual {p0}, Lcom/yuegchat/app/activities/HomeActivity;->finish()V'
n = s.count(fin)
if n:
    s = s.replace(fin, '    nop\n    nop\n    nop')
    changes.append('HomeActivity.onCreate 两处 finish → nop (%d 处)' % n)
write(rel, s)

# ---------- 2c. SplashActivity 改走稳定启动器 ----------
rel = os.path.join('com', 'yuegchat', 'app', 'SplashActivity.smali')
p = find(rel); assert p, 'SplashActivity.smali 不存在'
s_sp = read(rel)
print('  Splash invoke-super 行:', re.findall(r'^\s*invoke-super[^\n]*$', s_sp, re.M)[:3])
print('  Splash onCreate 头:', repr(s_sp[s_sp.find('.method protected onCreate'):s_sp.find('.method protected onCreate')+260]))
anchor = re.search(r'^(\s*)(invoke-super(?:/range)?\s+\{[^\n]*\},[^\n]*->onCreate\(Landroid/os/Bundle;\)V)\s*$', s_sp, re.M)
assert anchor, 'SplashActivity onCreate super 锚点未找到'
if 'CrashCatcher;->goHome' not in s_sp:
    ins = anchor.group(0) + '\n' + anchor.group(1) + 'invoke-static {p0}, Lcom/yuegchat/app/CrashCatcher;->goHome(Landroid/app/Activity;)V\n' + anchor.group(1) + 'return-void'
    s_sp = s_sp[:anchor.start()] + ins + s_sp[anchor.end():]
    changes.append('SplashActivity.onCreate → CrashCatcher.goHome（跳过动画与 3 秒 Handler）')
write(rel, s_sp)

# ---------- 3. SessionManager ----------
rel = os.path.join('com', 'yuegchat', 'app', 'utils', 'SessionManager.smali')
s = read(rel)
def in_method(src, name, fn):
    m = re.search(r'^\.method\s+[^\n]*\b' + re.escape(name) + r'\(.*?^\.end method', src, re.M | re.S)
    assert m, '找不到方法 ' + name
    return src[:m.start()] + fn(m.group(0)) + src[m.end():]
s = in_method(s, 'isLoggedIn', lambda b: b.replace('const/4 v2, 0x0', 'const/4 v2, 0x1', 1))
def default_account(b):
    return re.sub(r'(const-string\s+\w+,\s*)""', r'\1"teg00000000"', b)
s = in_method(s, 'getAccountId', default_account)
s = in_method(s, 'getUsername', default_account)
write(rel, s)
changes.append('SessionManager 免注册登录 + 本地身份 teg00000000')

# ---------- 4. CryptoUtils 默认密钥 ----------
rel = os.path.join('com', 'yuegchat', 'app', 'utils', 'CryptoUtils.smali')
s = read(rel)
def fix_key(b):
    b, n = re.subn(r'^(\s*)sget-object\s+(\w+),\s*Lcom/yuegchat/app/utils/CryptoUtils;->masterKey:[^\n]*$',
                   lambda m: m.group(1) + 'const-string ' + m.group(2) + ', "teg00000000"', b, flags=re.M)
    return b
s = in_method(s, 'encrypt', fix_key)
s = in_method(s, 'decrypt', fix_key)
write(rel, s)
changes.append('CryptoUtils 默认密钥常量化')

# ---------- 诊断 ----------
print('== smali 诊断 ==')
ha0 = read(os.path.join('com','yuegchat','app','activities','HomeActivity.smali'))
print('  .catch 行:', re.findall(r'^\.catch[^\n]*$', ha0, re.M)[:6])
print('  标签:', re.findall(r'^\s*:(catch\w*)\s*$', ha0, re.M)[:10])
print('  move-exception:', re.findall(r'^\s*move-exception[^\n]*$', ha0, re.M)[:6])
for lab in ['catch_0','catchall_0']:
    m=re.search(r'^\s*:'+lab+r'\s*$', ha0, re.M)
    if m: print('  标签',lab,'附近:',repr(ha0[m.start():m.start()+220]))
sm0 = read(os.path.join('com','yuegchat','app','utils','SessionManager.smali'))
for mn in ['getAccountId','getUsername','isLoggedIn']:
    q=re.search(r'^\.method\s+[^\n]*\b'+mn+r'\(.*?^\.end method', sm0, re.M|re.S)
    print('  SessionManager.'+mn+' 片段:', q.group(0)[:400].replace('\n',' | ') if q else 'NOT FOUND')
cu0 = read(os.path.join('com','yuegchat','app','utils','CryptoUtils.smali'))
for mn in ['encrypt','decrypt']:
    q=re.search(r'^\.method\s+[^\n]*\b'+mn+r'\(.*?^\.end method', cu0, re.M|re.S)
    print('  CryptoUtils.'+mn+' 片段:', q.group(0)[:400].replace('\n',' | ') if q else 'NOT FOUND')
print('== smali 源码修改 ==')
for c in changes: print('  ✓', c)

# ---------- 5. 改动自查 ----------
joined = '\n'.join(changes)
for key in ['CrashCatcher.install', 'CrashCatcher.mark', 'CrashCatcher.goHome', '两处 finish', 'SessionManager', 'CryptoUtils']:
    print('  改动检查', key, 'OK' if key in joined else '缺失')
app = read(os.path.join('com', 'yuegchat', 'app', 'App.smali'))
ha = read(os.path.join('com', 'yuegchat', 'app', 'activities', 'HomeActivity.smali'))
sm = read(os.path.join('com', 'yuegchat', 'app', 'utils', 'SessionManager.smali'))
cu = read(os.path.join('com', 'yuegchat', 'app', 'utils', 'CryptoUtils.smali'))
print('  最终文件检查 install/mark/goHome/teg00000000/finish:',
      'CrashCatcher;->install' in app, 'CrashCatcher;->mark' in ha, ('teg00000000' in sm, 'teg00000000' in cu), 'finish()V' not in ha)
sp = read(os.path.join('com', 'yuegchat', 'app', 'SplashActivity.smali'))
assert 'CrashCatcher;->install' in app and 'CrashCatcher;->mark' in ha and 'CrashCatcher;->goHome' in sp
assert 'teg00000000' in sm and 'teg00000000' in cu and 'finish()V' not in ha
print('自查通过：所有源码级改动均已落地')
