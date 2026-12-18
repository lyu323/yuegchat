# yuegchat · YUegChat 源码归档（本地免注册版 v3）

`com.yuegchat.app` / **1.0.1-beatyu**（versionCode 2）的源码归档与本地化改造。

> 原始 Java 工程已丢失，现存内容是从 APK 解包得到的
> **Dex 字节码 + 二进制资源 + Manifest**（`source/YUegChat_1.0.1-beatyu/`），
> 不是可直接 `gradle build` 的工程。改造采用 **Dex 二进制补丁** 方式，
> 通俗解释见 `docs/Dex补丁说明.md`。

## 当前状态（v3）
- 修复"一打开就闪退/进不去 app"：解析出 `HomeActivity.onCreate` 的
  try/catch 结构，把两处 `finish()` 改成 nop，异常时不再退出
- 本地身份改为 app 原生账号格式 `teg00000000`，加密默认密钥同步
- 关闭邮箱注册 / 邮箱验证码 / 后端域名 / SMTP 发信 / 注册与验证码接口
- 清理硬编码发件邮箱与 QQ 邮箱授权码
- 启动后无需任何账号直接进入主界面，数据留在本地 SQLite / SharedPreferences
- **签名与历次发布完全一致**（证书 SHA256 `bb9ed397…d72e`），可直接覆盖升级

## 目录
| 路径 | 内容 |
|---|---|
| `source/YUegChat_1.0.1-beatyu/` | APK 解包出的原始文件（classes.dex / resources.arsc / res / assets / Manifest） |
| `upstream/` | Gitee 上的 `YUegChat_1.0.1-beatyu.7z` 原件 |
| `patch/patch_dex.py` | Dex 修补（7 处指令 + 8 组字符串 + 重算 dex 头 + 自查） |
| `patch/build_apk.py` | 重新打包并用固定密钥签名 |
| `signing/yuegchat.jks` | 固定自签密钥（仅个人项目用，勿用于生产/商店） |
| `docs/项目分析.md` | 架构、类清单、账号/后端/邮件链路 |
| `docs/改造说明.md` | 关掉了什么、怎么做的、v2/v3 修订 |
| `docs/Bug检查与修复清单.md` | 全面静态检查逐条结论、v3 复盘与遗留限制 |
| `docs/Dex补丁说明.md` | **Dex 补丁是什么、为什么这么做、代价与替代方案** |
| `docs/安全与隐私提示.md` | 上游原包的风险项 |
| `.github/workflows/` | 从 Gitee 取包的桥接工作流 + 自动构建 APK 的 CI |

## 本地构建
```
pip install androguard
python3 patch/patch_dex.py
python3 patch/build_apk.py
```
需要 Android SDK build-tools 的 `apksigner`（或 Debian/Ubuntu 的 `apksigner` 包）。
CI 会自动跑同样流程并把 APK 传为 Actions artifact。

## 许可证
上游仓库未声明 LICENSE，使用请关注具体项目描述及代码上游依赖。
