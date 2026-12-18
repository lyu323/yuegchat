# -*- coding: utf-8 -*-
"""构建"诊断版" APK（以用户 Gitee commit 里的**原始 APK** 为基底，最大保真）。

只改三处，其余条目的压缩方式、顺序、extra 全部沿用原包：
  AndroidManifest.xml  → application android:name 等长改为 com.yuegchat.app.DgA
  classes.dex          → 换成 v3 修补版
  + classes2.dex       → 新增全局崩溃捕获器 (DgA)

崩溃栈写 logcat(YUEG_DIAG) + 应用私有外部 files/yueg_crash.txt
+ 尝试公共 Download/yueg_crash.txt + 内部 files 兜底。
"""
import os, zipfile, hashlib, subprocess, shutil, tempfile

W = '/data/workspace'
BASE_APK = W + '/yueg/from_gitee/apk7z/YUegChat_1.0.1-beatyu.apk'
V3DEX = W + '/yueg/build_v3/classes_patched.dex'
DIAG_DEX = W + '/yueg/diag/classes2.dex'
OUT = W + '/YUegChat-诊断版-抓崩溃栈.apk'
AS = ['java', '-jar', W + '/toolchain/root/usr/share/java/apksigner-31.0.2.jar']
KS = W + '/navproj/signing/navhub.jks'
assert os.path.exists(BASE_APK) and os.path.exists(V3DEX) and os.path.exists(DIAG_DEX)

old = 'com.yuegchat.app.App'.encode('utf-16le')
new = 'com.yuegchat.app.DgA'.encode('utf-16le')
assert len(old) == len(new) == 40
skip = {'META-INF/MANIFEST.MF', 'META-INF/TESTKEY.SF', 'META-INF/TESTKEY.RSA'}
v3 = open(V3DEX, 'rb').read()
d2 = open(DIAG_DEX, 'rb').read()

def build(unsigned):
    zin = zipfile.ZipFile(BASE_APK)
    with zipfile.ZipFile(unsigned, 'w') as o:
        for info in zin.infolist():
            rel = info.filename
            if rel in skip: continue
            if rel == 'AndroidManifest.xml':
                data = zin.read(rel)
                assert data.count(old) == 1
                data = data.replace(old, new)
            elif rel == 'classes.dex':
                data = v3
            else:
                data = zin.read(rel)
            zi = zipfile.ZipInfo(rel, date_time=info.date_time)
            zi.compress_type = info.compress_type
            zi.external_attr = info.external_attr
            zi.internal_attr = info.internal_attr
            zi.create_system = info.create_system
            zi.comment = info.comment
            if info.extra: zi.extra = info.extra
            # 原包只要求 resources.arsc 等关键条目 4 字节对齐，其余 STORED 条目
            # 未必对齐；一律沿用原布局，不额外插入 padding
            o.writestr(zi, data)
        # classes2.dex：STORED + 4 字节对齐
        zi = zipfile.ZipInfo('classes2.dex')
        zi.compress_type = zipfile.ZIP_STORED
        hdr = 30 + len('classes2.dex')
        pad = (4 - (o.fp.tell() + hdr) % 4) % 4
        if pad: zi.extra = b'\x00' * pad; hdr += pad
        assert (o.fp.tell() + hdr) % 4 == 0
        o.writestr(zi, d2)
    print('unsigned', os.path.getsize(unsigned))

tmp = tempfile.mkdtemp(prefix='yueg-diag-')
u, o = os.path.join(tmp, 'u.apk'), os.path.join(tmp, 'o.apk')
build(u)
if os.path.exists(OUT): os.remove(OUT)
cmd = AS + ['sign', '--ks', KS, '--ks-pass', 'pass:navhub2026', '--key-pass', 'pass:navhub2026',
            '--min-sdk-version', '21', '--v1-signing-enabled', 'true', '--v2-signing-enabled', 'true',
            '--out', o, u]
r = subprocess.run(cmd, capture_output=True, text=True, timeout=120)
assert r.returncode == 0, r.stderr[-800:]
v = subprocess.run(AS + ['verify', '--verbose', o], capture_output=True, text=True, timeout=60)
assert 'Verifies' in v.stdout
shutil.copyfile(o, OUT)
shutil.rmtree(tmp, ignore_errors=True)
print('APK', OUT, os.path.getsize(OUT), hashlib.sha256(open(OUT, 'rb').read()).hexdigest())
print(v.stdout.strip()[:300])

z = zipfile.ZipFile(OUT)
assert z.read('classes.dex') == v3 and z.read('classes2.dex') == d2
assert z.read('AndroidManifest.xml').count(new) == 1
base = zipfile.ZipFile(BASE_APK)
diff = [n for n in base.namelist() if n not in skip and n not in ('classes.dex', 'AndroidManifest.xml')
        and base.read(n) != z.read(n)]
print('自查：主 dex=v3、classes2.dex=DgA、Manifest 已改；其余条目与原包差异数 =', len(diff))
assert not diff
