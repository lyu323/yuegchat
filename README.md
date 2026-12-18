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
