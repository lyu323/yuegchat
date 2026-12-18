# 修补脚本

- `patch_dex.py`：从 `source/` 读取原始 classes.dex，做 2 字节指令替换 + 等长字符串替换，
  重算 Dex 头，输出 `build/classes_patched.dex`
- `build_apk.py`（见 `docs/改造说明.md` 中的完整流程）：把修补后的 dex 与原资源重新打包为 APK 并签名

依赖：Python 3、Android SDK build-tools（aapt2 / apksigner）、androguard（`pip install androguard`）。
脚本里的路径按本仓库根目录结构编写；密钥请自行准备，不要提交到仓库。
