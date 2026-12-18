# -*- coding: utf-8 -*-
"""用修补后的 classes.dex 重新打包 APK 并用固定密钥签名（仓库根目录运行）

    python3 patch/patch_dex.py && python3 patch/build_apk.py

输出 build/YUegChat-1.0.1-本地免注册版.apk。
签名密钥 signing/yuegchat.jks 与已发布版本完全一致（证书 SHA256
bb9ed3973da5dd2f0e736e854c694281c6ef1f7a90c350cee51758b1bfabd72e），
因此可直接覆盖安装，不会产生签名冲突。
"""
import os, zipfile, hashlib, subprocess, shutil, tempfile, glob

W = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(W, 'source', 'YUegChat_1.0.1-beatyu')
BUILD = os.path.join(W, 'build')
PATCHED = os.path.join(BUILD, 'classes_patched.dex')
UNSIGNED = os.path.join(BUILD, 'unsigned.apk')
OUT = os.path.join(BUILD, 'YUegChat-1.0.1-本地免注册版.apk')
KS = os.path.join(W, 'signing', 'yuegchat.jks')
KS_PASS = 'navhub2026'
os.makedirs(BUILD, exist_ok=True)
assert os.path.exists(PATCHED), '先运行 patch/patch_dex.py'
assert os.path.exists(KS), '缺少签名密钥 signing/yuegchat.jks'

def find_apksigner():
    p = shutil.which('apksigner')
    if p: return [p]
    for root in [os.environ.get('ANDROID_SDK_ROOT', ''), os.environ.get('ANDROID_HOME', ''), '/usr/lib/android-sdk']:
        for c in sorted(glob.glob(os.path.join(root, 'build-tools', '*', 'apksigner')), reverse=True):
            return [c]
    cands = [os.environ.get('APKSIGNER_JAR', '')]
    cands += sorted(glob.glob('/usr/share/java/apksigner*.jar'), reverse=True)
    cands += sorted(glob.glob('/data/workspace/toolchain/root/usr/share/java/apksigner*.jar'), reverse=True)
    j = next((c for c in cands if c and os.path.isfile(c)), None)
    return ['java', '-jar', j] if j else None

AS = find_apksigner()
assert AS, '未找到 apksigner（安装 Android SDK build-tools 或 Debian 包 apksigner）'

# 丢弃上游 TESTKEY 的 v1 签名块；关键条目 STORED 且 4 字节对齐
skip = {'META-INF/MANIFEST.MF', 'META-INF/TESTKEY.SF', 'META-INF/TESTKEY.RSA'}
stored = {'AndroidManifest.xml', 'resources.arsc', 'classes.dex', 'assets/rish_shizuku.dex'}
with zipfile.ZipFile(UNSIGNED, 'w') as o:
    for root, _, files in os.walk(SRC):
        for f in sorted(files):
            p = os.path.join(root, f)
            rel = os.path.relpath(p, SRC).replace(os.sep, '/')
            if rel in skip: continue
            data = open(PATCHED, 'rb').read() if rel == 'classes.dex' else open(p, 'rb').read()
            zi = zipfile.ZipInfo(rel)
            if rel in stored:
                zi.compress_type = zipfile.ZIP_STORED
                hdr = 30 + len(rel.encode('utf8'))
                pad = (4 - (o.fp.tell() + hdr) % 4) % 4
                if pad:
                    zi.extra = b'\x00' * pad; hdr += pad
                assert (o.fp.tell() + hdr) % 4 == 0
            else:
                zi.compress_type = zipfile.ZIP_DEFLATED
            o.writestr(zi, data)
print('unsigned', os.path.getsize(UNSIGNED))

def sign(src, dst):
    cmd = AS + ['sign', '--ks', KS, '--ks-pass', 'pass:' + KS_PASS,
                '--key-pass', 'pass:' + KS_PASS, '--min-sdk-version', '21',
                '--v1-signing-enabled', 'true', '--v2-signing-enabled', 'true',
                '--out', dst, src]
    try:
        r = subprocess.run(cmd, capture_output=True, text=True, timeout=60)
        return r.returncode == 0 and os.path.exists(dst) and os.path.getsize(dst) > 100000, r.stderr[-500:]
    except subprocess.TimeoutExpired:
        return False, 'apksigner 超时（可能是 overlay 文件系统读大文件异常）'

if os.path.exists(OUT): os.remove(OUT)
ok, err = sign(UNSIGNED, OUT)
if not ok:
    # 某些 overlay/网络文件系统上 apksigner 读大文件会报 Input/output error，
    # 复制到普通临时文件系统实体化后重试
    print('直接签名失败，改用临时目录重试：', err[:200])
    tmp = tempfile.mkdtemp(prefix='yueg-sign-')
    u2, o2 = os.path.join(tmp, 'u.apk'), os.path.join(tmp, 'o.apk')
    shutil.copyfile(UNSIGNED, u2)
    ok, err = sign(u2, o2)
    if ok: shutil.copyfile(o2, OUT)
    shutil.rmtree(tmp, ignore_errors=True)
assert ok, '签名失败：' + err

v = subprocess.run(AS + ['verify', '--verbose', OUT], capture_output=True, text=True, timeout=60)
print(v.stdout[:400], v.stderr[:200])
assert 'Verifies' in v.stdout
print('APK', OUT, os.path.getsize(OUT), hashlib.sha256(open(OUT, 'rb').read()).hexdigest())
