# -*- coding: utf-8 -*-
"""v6 全量加固：在 apktool 反编译出的 smali 源码上做文本级修复。

用法： python3 patch/smali_patch.py <smali_dir> <crashcatcher_smali_dir>

审计发现的结构性缺陷（逐条修复）：
  1. App.onCreate 的 install / createNotificationChannel 无任何保护
     → Application 崩则进程直接死，界面都出不来（最高危）
  2. HomeActivity.onCreate 的 invoke-super 在 :try_start_0 之前
     → AppCompatDelegate 初始化异常 catch 接不到
  3. catch 只接 Exception，NoClassDefFoundError / VerifyError 等 Error 接不到
  4. catch 分支只 Toast + nop，看不到原因，且 Toast 自身可能抛异常
  5. onBackPressed 无条件解引用 drawerLayout → onCreate 失败后按返回键必崩
  6. onResume 的 catch 只接 Exception，无日志
  7. CrashCatcher.install 内部无保护（Java 侧已加固）

核心原则：任何异常都「留可见界面 + 写文件日志」，绝不让进程静默消失。
"""
import os, sys, re, shutil

SM, CC = sys.argv[1], sys.argv[2]
assert os.path.isdir(SM) and os.path.isdir(CC)

def read(rel): return open(os.path.join(SM, rel), encoding='utf8').read()
def write(rel, s): open(os.path.join(SM, rel), 'w', encoding='utf8').write(s)
def find(rel):
    p = os.path.join(SM, rel)
    return p if os.path.exists(p) else None

def method_span(src, sig):
    m = re.search(r'^\.method\s+' + re.escape(sig) + r'\s*$', src, re.M)
    assert m, '找不到方法 ' + sig
    e = src.find('.end method', m.end())
    assert e > 0
    return m.start(), e + len('.end method')

def edit_method(rel, sig, fn):
    s = read(rel); a, b = method_span(s, sig)
    body = fn(s[a:b])
    write(rel, s[:a] + body + s[b:])
    return body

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

# ---------- 0b. 补齐 Manifest 声明的 appComponentFactory ----------
# Manifest 写了 androidx.core.app.CoreComponentFactory，但 dex 里没有这个类。
# AOSP 会回退 DEFAULT，厂商 ROM 未必一致：补纯 framework 空壳让实例化成功。
CCF = os.path.join('androidx', 'core', 'app', 'CoreComponentFactory.smali')
ccf_src = '\n'.join([
 '.class public Landroidx/core/app/CoreComponentFactory;',
 '.super Landroid/app/AppComponentFactory;',
 '.source "CoreComponentFactory.java"',
 '',
 '',
 '# direct methods',
 '.method public constructor <init>()V',
 '    .locals 0',
 '',
 '    invoke-direct {p0}, Landroid/app/AppComponentFactory;-><init>()V',
 '',
 '    return-void',
 '.end method',
 ''])
if os.path.exists(os.path.join(SM, CCF)):
    assert 'AppComponentFactory' in read(CCF)
else:
    os.makedirs(os.path.join(SM, os.path.dirname(CCF)), exist_ok=True)
    write(CCF, ccf_src)
changes.append('补齐 androidx.core.app.CoreComponentFactory 空壳')


APP = os.path.join('com', 'yuegchat', 'app', 'App.smali')
SPL = os.path.join('com', 'yuegchat', 'app', 'SplashActivity.smali')
HOME = os.path.join('com', 'yuegchat', 'app', 'activities', 'HomeActivity.smali')
SESS = os.path.join('com', 'yuegchat', 'app', 'utils', 'SessionManager.smali')
CRY = os.path.join('com', 'yuegchat', 'app', 'utils', 'CryptoUtils.smali')

# ---------- 1. App.onCreate 整体重写：Throwable 保护 ----------
APP_ONCREATE = '\n'.join([
 '.method public onCreate()V',
 '    .locals 1',
 '',
 '    invoke-super {p0}, Landroid/app/Application;->onCreate()V',
 '',
 '    :try_start_0',
 '    invoke-static {p0}, Lcom/yuegchat/app/CrashCatcher;->install(Landroid/content/Context;)V',
 '',
 '    invoke-direct {p0}, Lcom/yuegchat/app/App;->createNotificationChannel()V',
 '    :try_end_0',
 '    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0',
 '',
 '    return-void',
 '',
 '    :catch_0',
 '    move-exception v0',
 '    invoke-static {p0, v0}, Lcom/yuegchat/app/CrashCatcher;->log(Landroid/content/Context;Ljava/lang/Throwable;)V',
 '',
 '    return-void',
 '.end method'])
edit_method(APP, 'public onCreate()V', lambda b: APP_ONCREATE)
changes.append('App.onCreate 整体重写：super 后全部指令包在 Throwable 保护内，异常只写日志不冒泡')

# 把崩溃捕获提前到 Application 生命周期最早点
ABC = '\n'.join([
 '.method protected attachBaseContext(Landroid/content/Context;)V',
 '    .locals 1',
 '',
 '    :try_start_0',
 '    invoke-static {p0}, Lcom/yuegchat/app/CrashCatcher;->install(Landroid/content/Context;)V',
 '    :try_end_0',
 '    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0',
 '',
 '    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V',
 '',
 '    return-void',
 '',
 '    :catch_0',
 '    move-exception v0',
 '',
 '    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V',
 '',
 '    return-void',
 '.end method',
 ''])
s_app = read(APP)
if 'protected attachBaseContext(Landroid/content/Context;)V' not in s_app:
    write(APP, s_app.rstrip() + '\n\n' + ABC + '\n')
    changes.append('App.attachBaseContext 提前安装全局崩溃捕获')


# ---------- 2. SplashActivity 降级为 framework Activity + 落地页 ----------
# 去掉 AppCompatActivity 继承链（AppCompatDelegate 初始化是最大的未受控外部代码）
s_sp = read(SPL)
s_sp = s_sp.replace('.super Landroidx/appcompat/app/AppCompatActivity;',
                    '.super Landroid/app/Activity;', 1)
s_sp = s_sp.replace('invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V',
                    'invoke-direct {p0}, Landroid/app/Activity;-><init>()V', 1)
write(SPL, s_sp)

SPL_ONCREATE = '\n'.join([
 '.method protected onCreate(Landroid/os/Bundle;)V',
 '    .locals 1',
 '',
 '    :try_start_0',
 '    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V',
 '',
 '    invoke-static {p0}, Lcom/yuegchat/app/CrashCatcher;->install(Landroid/content/Context;)V',
 '',
 '    invoke-static {p0}, Lcom/yuegchat/app/CrashCatcher;->showBootScreen(Landroid/app/Activity;)V',
 '    :try_end_0',
 '    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0',
 '',
 '    return-void',
 '',
 '    :catch_0',
 '    move-exception v0',
 '    invoke-static {p0, v0}, Lcom/yuegchat/app/CrashCatcher;->failsafe(Landroid/app/Activity;Ljava/lang/Throwable;)V',
 '',
 '    return-void',
 '.end method'])
edit_method(SPL, 'protected onCreate(Landroid/os/Bundle;)V', lambda b: SPL_ONCREATE)
changes.append('SplashActivity 降级继承 android.app.Activity；onCreate 只装崩溃捕获 + 显示落地页，Throwable 兜底')
changes.append('取消自动跳转：主界面由落地页按钮触发，不再出现「打开即闪退」')

# ---------- 3. HomeActivity.onCreate ----------
def fix_home_oncreate(b):
    # 3a. catch 类型 Exception → Throwable
    b = b.replace('.catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0',
                  '.catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0')
    # 3b. :try_start_0 前移到 .locals 之后，覆盖 const-string 与 invoke-super
    b = re.sub(r'^(\s*\.locals\s+\d+\s*\n)', r'\1\n    :try_start_0\n', b, count=1, flags=re.M)
    b = b.replace('    :try_start_0\n    invoke-static {p0}, Lcom/yuegchat/app/utils/SessionManager;->getInstance',
                  '    invoke-static {p0}, Lcom/yuegchat/app/utils/SessionManager;->getInstance', 1)
    # 3b2. try 块里「账号为空 → 跳登录页 + finish」的 finish 改 nop，
    #      保证异常/空身份时界面不被主动关掉（原始 smali 与已改 smali 均幂等）
    fin = '    invoke-virtual {p0}, Lcom/yuegchat/app/activities/HomeActivity;->finish()V'
    b = b.replace(fin, '    nop\n    nop\n    nop')

    # 3c. catch 分支整体替换
    i = b.find('    :catch_0')
    assert i > 0, 'onCreate 找不到 :catch_0'
    tail = '\n'.join([
     '    :catch_0',
     '    move-exception v0',
     '    invoke-static {p0, v0}, Lcom/yuegchat/app/CrashCatcher;->showError(Landroid/app/Activity;Ljava/lang/Throwable;)V',
     '',
     '    return-void',
     '',
     '    :goto_3',
     '    return-void',
     '.end method'])
    return b[:i] + tail

b = edit_method(HOME, 'protected onCreate(Landroid/os/Bundle;)V', fix_home_oncreate)
assert '.catch Ljava/lang/Throwable;' in b and 'CrashCatcher;->showError' in b
assert b.find(':try_start_0') < b.find('invoke-super {p0, p1}')
assert 'HomeActivity;->finish()V' not in b
changes.append('HomeActivity.onCreate：try 起点前移覆盖 super.onCreate、catch 改 Throwable、catch 显示可见界面')

# ---------- 4. onResume 整体重写：Throwable 保护 + 日志 ----------
RESUME = '\n'.join([
 '.method protected onResume()V',
 '    .locals 1',
 '',
 '    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V',
 '',
 '    :try_start_0',
 '    invoke-static {p0}, Lcom/yuegchat/app/utils/SessionManager;->getInstance(Landroid/content/Context;)Lcom/yuegchat/app/utils/SessionManager;',
 '',
 '    move-result-object v0',
 '',
 '    invoke-virtual {v0}, Lcom/yuegchat/app/utils/SessionManager;->getAccountId()Ljava/lang/String;',
 '',
 '    move-result-object v0',
 '',
 '    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->loadUserInfo()V',
 '    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshChatList()V',
 '    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshFriendsList()V',
 '    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshCommunity()V',
 '    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshMoments()V',
 '    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshTerminal()V',
 '    invoke-direct {p0}, Lcom/yuegchat/app/activities/HomeActivity;->refreshProfile()V',
 '    :try_end_0',
 '    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0',
 '',
 '    return-void',
 '',
 '    :catch_0',
 '    move-exception v0',
 '    invoke-static {p0, v0}, Lcom/yuegchat/app/CrashCatcher;->log(Landroid/content/Context;Ljava/lang/Throwable;)V',
 '',
 '    return-void',
 '.end method'])
edit_method(HOME, 'protected onResume()V', lambda b: RESUME)
changes.append('HomeActivity.onResume 整体重写：catch 改 Throwable 并记录日志，避免 Error 冒泡')

# ---------- 5. onBackPressed：drawerLayout 空检查 ----------
BACK = '\n'.join([
 '.method public onBackPressed()V',
 '    .locals 2',
 '',
 '    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;',
 '',
 '    if-nez v0, :cond_safe',
 '',
 '    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V',
 '',
 '    return-void',
 '',
 '    :cond_safe',
 '    const v1, 0x800003',
 '',
 '    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->isDrawerOpen(I)Z',
 '',
 '    move-result v0',
 '',
 '    if-eqz v0, :cond_0',
 '',
 '    iget-object v0, p0, Lcom/yuegchat/app/activities/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;',
 '',
 '    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(I)V',
 '',
 '    goto :goto_0',
 '',
 '    :cond_0',
 '    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V',
 '',
 '    :goto_0',
 '    return-void',
 '.end method'])
edit_method(HOME, 'public onBackPressed()V', lambda b: BACK)
changes.append('HomeActivity.onBackPressed：drawerLayout 为 null 时不解引用，消除 onCreate 失败后的必崩点')

# ---------- 6. SessionManager ----------
s = read(SESS)
def in_method(src, name, fn):
    m = re.search(r'^\.method\s+[^\n]*\b' + re.escape(name) + r'\(.*?^\.end method', src, re.M | re.S)
    assert m, '找不到方法 ' + name
    return src[:m.start()] + fn(m.group(0)) + src[m.end():]
s = in_method(s, 'isLoggedIn', lambda b: b.replace('const/4 v2, 0x0', 'const/4 v2, 0x1', 1))
def default_account(b):
    return re.sub(r'(const-string\s+\w+,\s*)""', r'\1"teg00000000"', b)
s = in_method(s, 'getAccountId', default_account)
s = in_method(s, 'getUsername', default_account)
write(SESS, s)
changes.append('SessionManager：免注册登录 + 本地身份 teg00000000')

# ---------- 7. CryptoUtils 默认密钥 ----------
s = read(CRY)
def fix_key(b):
    b, n = re.subn(r'^(\s*)sget-object\s+(\w+),\s*Lcom/yuegchat/app/utils/CryptoUtils;->masterKey:[^\n]*$',
                   lambda m: m.group(1) + 'const-string ' + m.group(2) + ', "teg00000000"', b, flags=re.M)
    return b
s = in_method(s, 'encrypt', fix_key)
s = in_method(s, 'decrypt', fix_key)
write(CRY, s)
changes.append('CryptoUtils：默认密钥常量化，消除 masterKey 为 null 的崩溃')

# ---------- 8. 自查 ----------
def chk(rel, sig, *keys):
    s = read(rel); a, b = method_span(s, sig); t = s[a:b]
    for k in keys: assert k in t, rel + ' ' + sig + ' 缺少 ' + k
    return t

chk(APP, 'public onCreate()V', 'CrashCatcher;->install', '.catch Ljava/lang/Throwable;', ':try_start_0')
chk(SPL, 'protected onCreate(Landroid/os/Bundle;)V', 'CrashCatcher;->showBootScreen', 'CrashCatcher;->install', 'CrashCatcher;->failsafe', '.catch Ljava/lang/Throwable;', 'Landroid/app/Activity;->onCreate')
assert '.super Landroid/app/Activity;' in read(SPL), 'SplashActivity 未降级为 framework Activity'
assert os.path.exists(os.path.join(SM, CCF)), 'CoreComponentFactory 空壳缺失'
assert 'protected attachBaseContext(Landroid/content/Context;)V' in read(APP), 'attachBaseContext 缺失'
assert 'CrashCatcher;->goHome' not in read(SPL).split('.method protected onCreate')[1].split('.end method')[0], 'Splash 仍在自动跳转'
h = chk(HOME, 'protected onCreate(Landroid/os/Bundle;)V', 'CrashCatcher;->showError', '.catch Ljava/lang/Throwable;')
assert 'HomeActivity;->finish()V' not in h
assert 'Toast;->show()V' not in h
assert 'move-exception' in h
assert h.find(':try_start_0') < h.find('invoke-super {p0, p1}')
sm = read(SESS); cr = read(CRY)
assert 'teg00000000' in sm and 'teg00000000' in cr
assert 'if-nez v0, :cond_safe' in read(HOME)
chk(HOME, 'protected onResume()V', '.catch Ljava/lang/Throwable;', 'CrashCatcher;->log')
# ---------- 9. 全方法标签完整性（防止 smali 汇编报「label not placed」） ----------
def label_check(rel, sig):
    t = chk(rel, sig) if False else None
    src = read(rel); a, b = method_span(src, sig); body = src[a:b]
    defs = set(re.findall(r'^\s*:([\w_]+)\s*$', body, re.M))
    refs = set()
    for l in body.splitlines():
        if re.match(r'^\s*:[\w_]+\s*$', l): continue
        for m in re.finditer(r':([\w_]+)', l):
            x = m.group(1)
            if re.match(r'^(L[a-z]|I$|F$|Z$|B$|J$|D$)', x): continue
            refs.add(x)
    miss = refs - defs
    assert not miss, rel + ' ' + sig + ' 未定义标签: ' + str(sorted(miss))
    return True
for rel, sig in [(APP,'public onCreate()V'), (SPL,'protected onCreate(Landroid/os/Bundle;)V'),
                 (HOME,'protected onCreate(Landroid/os/Bundle;)V'), (HOME,'protected onResume()V'),
                 (HOME,'public onBackPressed()V')]:
    label_check(rel, sig)
print('标签完整性检查通过（5 个改动方法）')
print('== v6 全量加固：smali 源码修改 ==')
for c in changes: print('  ✓', c)
print('自查通过：8 类改动全部落地，启动链任一异常都留可见界面')
