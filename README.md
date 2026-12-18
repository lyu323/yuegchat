# yuegchat · YUegChat 源码归档

`com.yuegchat.app` / **1.0.1-beatyu**（versionCode 2）的源码归档与本地化改造。

> 原始 Java 工程已丢失，现存内容是从 APK 解包得到的
> **Dex 字节码 + 二进制资源 + Manifest**（即 `source/YUegChat_1.0.1-beatyu/`），
> 不是可直接 `gradle build` 的工程。部分逻辑经过 D8 编译，类/方法名虽保留，
> 但无法还原成原始 Java 源码；本次改造采用 **Dex 二进制补丁** 方式。

## 目录

| 路径 | 内容 |
|---|---|
| `source/YUegChat_1.0.1-beatyu/` | 从 APK 解包出的原始文件（classes.dex、resources.arsc、res/、assets/、AndroidManifest.xml） |
| `patch/patch_dex.py` | 本次改造的 Dex 修补脚本（可复现） |
| `patch/build_apk.py` | 用修补后 Dex 重打包并签名的脚本（可复现） |
| `docs/项目分析.md` | 架构、类清单、账号/后端/邮件链路分析 |
| `docs/改造说明.md` | 本次关闭了什么、怎么做的、如何复现 |
| `docs/安全与隐私提示.md` | 硬编码邮箱、域名、明文 HTTP 等风险项 |
| `.github/workflows/bridge-gitee-source.yml` | 从 Gitee 取回项目包并解压提交的工作流 |

## 本次改造（本地免注册版）

- 关闭 **邮箱注册 / 邮箱验证码登录 / 忘记密码 / 账号设置里的换绑邮箱** 的实际可达性
- 关闭 **后端域名**（`yuegchat.huanyu1823.asia`）、**SMTP 发信**（`smtp.qq.com`）与 **`/api/auth/send_code`** 验证码接口
- 启动后 **无需任何账号** 直接进入主界面，全部数据留在本地 SQLite / SharedPreferences
- 保留原有聊天、朋友圈、联系人、Shizuku 终端、插件系统、二维码等本地功能

详见 `docs/改造说明.md`。APK 不随仓库分发，需要时运行 `patch/build_apk.py` 自行生成。

## 许可证

上游仓库未声明 LICENSE，使用请关注具体项目描述及代码上游依赖。
