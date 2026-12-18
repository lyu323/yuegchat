# -*- coding: utf-8 -*-
"""YUegChat 1.0.1-beatyu：关闭邮箱注册/验证码/后端域名，改为纯本地免注册。

做法：只改 dex 中的 2 字节指令 + 等长字符串替换，不改结构、不重排偏移；
改完重算 dex header 的 adler32 checksum 与 SHA1 signature。
"""
import os, sys, zlib, hashlib, zipfile, struct, shutil, subprocess

W = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = W + '/source/YUegChat_1.0.1-beatyu'
DEX = SRC + '/classes.dex'
OUT = W + '/build/YUegChat-1.0.1-本地免注册版.apk'
UNSIGNED = W + '/build/unsigned.apk'
BT = W + '/toolchain/root/usr/lib/android-sdk/build-tools/debian'
AJ = W + '/toolchain/root/usr/lib/android-sdk/platforms/android-23/android.jar'
APKSIGNER = ['java', '-jar', W + '/toolchain/root/usr/share/java/apksigner-31.0.2.jar']
KS = W + '/navproj/signing/navhub.jks'

b = bytearray(open(DEX, 'rb').read())
orig_sha = hashlib.sha256(bytes(b)).hexdigest()
print('原始 classes.dex', len(b), orig_sha[:20])

# ---------- 1. isLoggedIn() 恒返回 true ----------
# code_item @3068136, insns 起始 = +16, move-result v0 在 insns +16 字节
OFF = 3068136 + 16 + 16
assert b[OFF:OFF+2] == b'\x0a\x00', '未命中 move-result v0，终止'
assert b[OFF+2:OFF+4] == b'\x0f\x00', '未命中 return v0，终止'
b[OFF:OFF+2] = b'\x12\x10'   # const/4 v0, 1  （与 move-result v0 同为 2 字节）
print('① isLoggedIn: move-result v0 -> const/4 v0,1 @', OFF)

# ---------- 2. 等长替换：后端域名 / SMTP / 发件邮箱 / 验证码接口 ----------
repl = {
    b'http://yuegchat.huanyu1823.asia/api/app_sync': b'http://127.0.0.1' + b'/' * 28,
    b'http://yuegchat.huanyu1823.asia':              b'http://127.0.0.1' + b'/' * 15,
    b'https://yuegchat.huanyu1823.asia':             b'https://127.0.0.1' + b'/' * 15,
    b'smtp.qq.com':                                 b'127.0.0.1:0',
    b'3013884522@qq.com':                           b'nobody1@127.0.0.1',
    b'/api/auth/send_code':                         b'/api/auth/disabled_',
    b'/api/auth/register':                          b'/api/auth/local___',
}
for old, new in repl.items():
    assert len(old) == len(new), (old, len(old), len(new))
    n = bytes(b).count(old)
    if n == 0:
        print('  跳过(未找到)', old.decode()); continue
    b = bytearray(bytes(b).replace(old, new))
    print('② 等长替换', old.decode(), '->', new.decode(), '命中', n)
assert len(b) == os.path.getsize(DEX), 'dex 长度变化，结构损坏'

# ---------- 3. 重算 dex header ----------
b[12:32] = hashlib.sha1(bytes(b[32:])).digest()   # signature 必须先写
b[8:12] = struct.pack('<I', zlib.adler32(bytes(b[12:])) & 0xffffffff)  # checksum 覆盖 signature
print('③ 重算 checksum / signature 完成')
PATCHED = W + '/build/classes_patched.dex'
open(PATCHED, 'wb').write(bytes(b))
print('修补后 SHA256', hashlib.sha256(bytes(b)).hexdigest()[:20])

# 校验：androguard 能否重新解析
subprocess.run([sys.executable, '-m', 'pip', 'install', '--quiet', 'androguard'], capture_output=True)
r = subprocess.run([sys.executable, '-c', '''
from androguard.core.dex import DEX
d=DEX(open("%s","rb").read())
for c in d.get_classes():
    if c.get_name()=="Lcom/yuegchat/app/utils/SessionManager;":
        for m in c.get_methods():
            if m.get_name()=="isLoggedIn":
                print([i.get_name()+" "+i.get_output()[:60] for i in m.get_code().get_bc().get_instructions()])
''' % PATCHED], capture_output=True, text=True)
print('④ dex 复核:', r.stdout.strip()[:400], r.stderr.strip()[:200])

