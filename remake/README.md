# YUegChat 重制版源码工程

用 apktool 从原始 APK 反编译出的**可编辑、可回编**源码工程：

- `smali/`：3000+ 个 smali 文件，含本轮全部修改与 CrashCatcher
- `res/`：完整反编译资源，`public.xml` 固定了原资源 ID，回编后 ID 不变
- `AndroidManifest.xml`：原包的安全版本（compileSdkVersionCodename=12）
- `apktool.yml`：apktool 工程配置
- `smali_patch.py`：本轮全部文本级修改（可读可 review）
- `CrashCatcher.java`：崩溃捕获器源码

## 本轮修改清单
1. `App.onCreate` → `CrashCatcher.install(this)`
2. `SplashActivity.onCreate` 整体重制为极简启动器（跳过粒子动画与 3 秒 Handler）
3. `HomeActivity.onCreate` catch 分支 → `CrashCatcher.mark`，两处 `finish()` → nop
4. `SessionManager`：免注册登录 + 本地身份 `teg00000000`
5. `CryptoUtils`：默认密钥常量化
6. 后端域名 / SMTP / 发件邮箱 / 授权码 / 注册接口等长清理

## 复现构建
```
java -jar apktool_2.10.0.jar b -f -o rebuilt.apk <本目录>
apksigner sign --ks yuegchat.jks ... --out final.apk rebuilt.apk
```
完整自动化见仓库 `.github/workflows/smali-rebuild.yml`。
