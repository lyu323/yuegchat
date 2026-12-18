# yuegchat

YUegChat 项目源码归档（从 APK 反编译后整理，部分代码可能仍带加密/混淆）。

- 上游项目包：`YUegChat_1.0.1-beatyu.7z`（Gitee `lyu23/yuegchat` 的 `lyu` 分支）
- `upstream/`：项目包原件
- `source/`：解压后的源码与资源

本仓库暂未声明开源许可证，使用请关注具体项目描述及代码上游依赖。


## 诊断版与反编译源码（本轮新增）
- `release/YUegChat-反编译源码.zip`：从 Gitee 指定 commit 拉包后由 jadx 反编译出的
  Java 近似源码（1300+ 文件），CI `fetch-gitee-decompile` 生成
- `release/YUegChat_1.0.1-beatyu.apk.7z`：用户上传的**原始 APK** 压缩包
- `diag/`：诊断版源码与构建脚本，见 `docs/诊断版与反编译说明.md`
- 诊断版 APK 以原始 APK 为基底，只改 3 处并追加全局崩溃捕获器，
  用于抓真实崩溃栈定位"一打开就闪退"


## 源码级修改版（本轮最终产物）
- `release/YUegChat-源码修改版.apk`：**装这个**。以原始 APK 为基底，Manifest 与其余 600 条目逐字节一致，单 `classes.dex`，同证书可直接覆盖
- `patch/smali_patch.py`：apktool 反编译出的 smali 文本级修改（可读可 review）
- `.github/workflows/smali-rebuild.yml`：反编译→改 smali→回编→清外发常量→重打包签名全流程 CI
- `diag/CrashCatcher.java` / `diag/classes3.dex`：崩溃捕获器源码与编译产物
- 详见 `docs/源码级修改版说明.md`（含安装失败根因与逐项验证结果）


## 重制版（最新）
- `release/YUegChat-源码修改版.apk`：**装这个**。在反编译 smali 源码上把
  `SplashActivity.onCreate` 整体重写为 3 条指令的极简启动器，跳过粒子动画与 3 秒 Handler，
  直接进主界面；基底换成 apktool 回编产物使 dex 与 resources.arsc 自洽
- `release/YUegChat-重制版源码工程.zip`：4799 项完整可回编工程
- `remake/README.md`：修改清单与复现构建方式
- 详见 `docs/重制版说明.md`


## v7 落地版（当前最新）
- `release/YUegChat-源码修改版.apk`：**装这个**。launcher 降级为 `android.app.Activity`，
  不再自动跳转主界面，改为显示纯代码落地页（「进入主界面」/「查看崩溃日志」两个按钮）；
  启动链任意异常都留可见界面 + 写 `yueg_crash.txt`，不会再静默闪退
- 全量审计见 `docs/全量检查与修复报告.md`，使用见 `docs/使用说明.md`


## v8 最终修复（当前最新）
- launcher 主题等长换成 framework `Theme.Material.NoActionBar`（`@android:0103022E`），
  消除 `android.app.Activity` 与 AppCompat 主题在 `attach` 阶段的分歧；application 主题保持原值
- `App.attachBaseContext` 最早安装全局崩溃捕获，`attach` 之前抛的异常也会写 `yueg_crash.txt`
- 复核确认 `androidx.core.app.CoreComponentFactory` 本就在 dex 中，CI 加断言保护其不被误删
- 全量复验与边界说明见 `docs/最终修复报告.md`
