# 修补与构建脚本（v3）

在**仓库根目录**运行：

```
pip install androguard
python3 patch/patch_dex.py       # 读取 source/ 原始 dex → build/classes_patched.dex
python3 patch/build_apk.py       # 重新打包 + 用 signing/yuegchat.jks 签名
```

产物 `build/YUegChat-1.0.1-本地免注册版.apk`。

- `patch_dex.py`：7 处等长指令修补（含把 `HomeActivity.onCreate` 两处 `finish()` 改 nop）
  \+ 8 组等长字符串替换 + 重算 dex 头 + 自查断言
- `build_apk.py`：丢弃上游 TESTKEY 签名块，关键条目 STORED 且 4 字节对齐，
  apksigner v1/v2/v3 签名并 verify；overlay 文件系统读大文件异常时自动走临时目录中转
- `signing/yuegchat.jks`：与所有已发布版本**同一密钥**（证书 SHA256
  `bb9ed3973da5dd2f0e736e854c694281c6ef1f7a90c350cee51758b1bfabd72e`），
  保证可直接覆盖升级、不产生签名冲突。仅用于个人项目自签，勿用于生产/商店发布

CI：`.github/workflows/build-local-apk.yml` 自动跑同样两步并把 APK 传为 Actions artifact。
