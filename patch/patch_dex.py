# -*- coding: utf-8 -*-
"""YUegChat 本地免注册版 v3 · Dex 修补（可复现，仓库根目录运行）

    pip install androguard
    python3 patch/patch_dex.py                      # 默认 source/ 原始 dex
    python3 patch/patch_dex.py in.dex out.dex    # 也可指定任意 dex（smali 重汇编后用）

读取 source/YUegChat_1.0.1-beatyu/classes.dex，做等长指令/字符串替换，
输出 build/classes_patched.dex。不改 dex 结构、不移动偏移表。

v3 要点：账号默认值改成 app 原生格式 teg00000000；
把 HomeActivity.onCreate 两处 finish() 改成 nop，保证异常时不退出 app。
"""
import os, sys, struct, zlib, hashlib
from androguard.core.dex import DEX as DexParser

W = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEX_PATH = sys.argv[1] if len(sys.argv) > 1 else os.path.join(W, 'source', 'YUegChat_1.0.1-beatyu', 'classes.dex')
BUILD = os.path.join(W, 'build')
OUT = sys.argv[2] if len(sys.argv) > 2 else os.path.join(BUILD, 'classes_patched.dex')
os.makedirs(BUILD, exist_ok=True)

b = bytearray(open(DEX_PATH, 'rb').read())
print('读取', DEX_PATH, len(b), 'bytes', hashlib.sha256(bytes(b)).hexdigest()[:16])
d = DexParser(bytes(b))
IDX = d.get_strings().index('teg00000000')
assert IDX < struct.unpack_from('<I', b, 56)[0] and 'teg00000000' in d.get_strings()

def codeitems():
    for c in d.get_classes():
        for m in c.get_methods():
            co = m.get_code()
            if not co: continue
            acc = 0
            for i in co.get_bc().get_instructions():
                yield c, m, co, acc, i
                acc += i.get_length()

patches = []
for c, m, co, acc, i in codeitems():
    cls, meth = c.get_name(), m.get_name()
    off = co.offset + 16 + acc
    raw = bytes(i.get_raw())
    # ① 免注册：getBoolean 默认值 false→true；const/4 编码 0x12 B|A，低 nibble 是寄存器
    if cls == 'Lcom/yuegchat/app/utils/SessionManager;' and meth == 'isLoggedIn' and i.get_name() == 'const/4':
        assert raw == b'\x12\x02'
        patches.append((off, b'\x12\x12', 'isLoggedIn 默认值 true'))
    # ② 非空且符合 "teg+8位数字" 账号格式的本地身份
    if cls == 'Lcom/yuegchat/app/utils/SessionManager;' and meth in ('getAccountId', 'getUsername') \
            and i.get_name() == 'const-string' and raw == b'\x1a\x02\x00\x00':
        patches.append((off, b'\x1a\x02' + struct.pack('<H', IDX), meth + ' 默认值 teg00000000'))
    # ③ CryptoUtils.masterKey 恒 null，encrypt/decrypt 会 deriveKey(null) NPE
    if cls == 'Lcom/yuegchat/app/utils/CryptoUtils;' and meth in ('encrypt', 'decrypt') \
            and i.get_name() == 'sget-object' and 'masterKey' in i.get_output():
        patches.append((off, b'\x1a' + bytes([raw[1]]) + struct.pack('<H', IDX),
                        'CryptoUtils.' + meth + ' 默认密钥常量化'))
    # ④ 两处 finish() → nop：空账号分支 + catch 异常分支，保证不退出 app
    if cls == 'Lcom/yuegchat/app/activities/HomeActivity;' and meth == 'onCreate' \
            and i.get_name() == 'invoke-virtual' and 'HomeActivity;->finish()V' in i.get_output():
        assert raw == b'\x6e\x10\x24\x8a\x07\x00'
        patches.append((off, b'\x00' * 6, 'HomeActivity.onCreate finish→nop'))
assert len(patches) == 7, [p[2] for p in patches]
for off, new, desc in patches:
    b[off:off+len(new)] = new
    print('  指令', desc, '@', off)

# 等长字符串替换：后端域名 / SMTP / 发件邮箱 / 授权码 / 注册与验证码接口
repl = {
    b'http://yuegchat.huanyu1823.asia/api/app_sync': b'http://127.0.0.1' + b'/' * 28,
    b'http://yuegchat.huanyu1823.asia':              b'http://127.0.0.1' + b'/' * 15,
    b'https://yuegchat.huanyu1823.asia':             b'https://127.0.0.1' + b'/' * 15,
    b'smtp.qq.com':                                 b'127.0.0.1:0',
    b'3013884522@qq.com':                           b'nobody1@127.0.0.1',
    b'hhladujqovzvdfih':                            b'0000000000000000',
    b'/api/auth/send_code':                         b'/api/auth/disabled_',
    b'/api/auth/register':                          b'/api/auth/local___',
}
for old, new in repl.items():
    assert len(old) == len(new)
    n = bytes(b).count(old)
    if n: b = bytearray(bytes(b).replace(old, new))
    print('  字符串', old.decode(), '命中', n)
assert len(b) == os.path.getsize(DEX_PATH)

# 重算 dex 头：signature 先写，checksum 后写（覆盖 signature 字段）
b[12:32] = hashlib.sha1(bytes(b[32:])).digest()
b[8:12] = struct.pack('<I', zlib.adler32(bytes(b[12:])) & 0xffffffff)
open(OUT, 'wb').write(bytes(b))
print('输出', OUT, hashlib.sha256(bytes(b)).hexdigest())

# 自查
d2 = DexParser(bytes(b))
get = lambda cls, name: [m for c in d2.get_classes() if c.get_name() == cls
                         for m in c.get_methods() if m.get_name() == name][0]
sm = get('Lcom/yuegchat/app/utils/SessionManager;', 'isLoggedIn')
sig = [i.get_name() for i in sm.get_code().get_bc().get_instructions()]
assert sig == ['iget-object', 'const-string', 'const/4', 'invoke-interface', 'move-result', 'return']
assert any(i.get_output().strip() == 'v2, 1' for i in sm.get_code().get_bc().get_instructions())
oc = get('Lcom/yuegchat/app/activities/HomeActivity;', 'onCreate')
fins = [i for i in oc.get_code().get_bc().get_instructions() if 'HomeActivity;->finish()V' in i.get_output()]
nops = sum(1 for i in oc.get_code().get_bc().get_instructions() if i.get_name() == 'nop')
assert not fins and nops >= 6
for s in [b'yuegchat.huanyu1823.asia', b'smtp.qq.com', b'3013884522@qq.com',
          b'hhladujqovzvdfih', b'/api/auth/send_code', b'/api/auth/register']:
    assert s not in bytes(b), s
print('自查通过：指令结构完整、两处 finish 已消除、外发常量与凭据残留 0')
