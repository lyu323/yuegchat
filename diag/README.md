# 诊断版（抓崩溃栈）

## 构成
- `DgA.java`：新的 Application 类，安装全局 `UncaughtExceptionHandler`，
  把完整堆栈（含 cause 链）写 `Log.e("YUEG_DIAG", ...)` 与
  `getExternalFilesDir()/yueg_crash.txt`，并尝试写公共 Download 目录。
- `build_diag.py`：以**用户 Gitee commit 里的原始 APK**为基底，只改三处：
  `AndroidManifest.xml` 的 `android:name` 等长换成 `com.yuegchat.app.DgA`、
  `classes.dex` 换成 `patch/` 产出的 v3 修补版、追加 `classes2.dex`。
  其余 600 个条目的压缩方式、顺序、extra 全部沿用原包（脚本末尾断言差异数为 0）。
- `classes2.dex` 由 JDK `javac` + `dx` 从 `DgA.java` 生成：
  ```
  javac -source 8 -target 8 -bootclasspath com.android.android-23.jar -d classes DgA.java
  java -cp com.android.dx.jar com.android.dx.command.Main --dex --min-sdk-version=21 --output=classes2.dex classes
  ```
  Android 5.0+ 原生 multidex 会自动加载 `classes2.dex`。

## 为什么这样能抓到栈
`AppCompatDelegateImpl.<clinit>` 也会装一个 handler 包装器，它把先前的 handler
存成 `val$defHandler` 并在 `uncaughtException` 里回调，所以不冲突。

## 复现
把原始 APK 放到 `../yueg/from_gitee/apk7z/YUegChat_1.0.1-beatyu.apk`
（CI `fetch-gitee-decompile` 会把它拉进 `release/`），然后运行 `python3 diag/build_diag.py`。
产物 `YUegChat-诊断版-抓崩溃栈.apk`，同密钥签名，可直接覆盖安装。
