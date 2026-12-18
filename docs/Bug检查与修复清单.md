# v2 全面 Bug 检查与修复清单

对解包出的 `classes.dex`（4,881,632 字节、37,633 个字符串、604 个类）做静态检查，
逐条记录发现与处置。

## 一、导致"一打开就闪退/秒退"的问题（已修）

| # | 问题 | 证据 | 处置 |
|---|---|---|---|
| 1 | `HomeActivity.onCreate` 拿到空 `currentAccount` 就直接 `startActivity(LoginActivity)` + `finish()`；`onCreate` 还有 catch 块走 "加载失败，请重试" + `finish()`。Splash 是 `noHistory`，因此界面一闪就退回桌面 | `HomeActivity.onCreate` 反汇编中的 `if-eqz` + `goto/16 +0c8h` 与末尾 Toast/finish 分支 | `getAccountId()` / `getUsername()` 的默认返回值由 `""` 改为 `"YUegChat"`，主界面拿到非空的本地身份 |
| 2 | v1 把 `isLoggedIn()` 里的 `move-result v0` 换成 `const/4 v0,1`，虽属合法写法（`invoke` 结果可丢弃），但改变了寄存器数据流，属高风险补丁 | 原 dex 中 10,116 处 `invoke` 结果未消费，证明丢弃返回值合法；v1 的写法不是 verifier 拒绝原因，但不够保守 | v2 改为只把 `getBoolean` 的默认参数 `false→true`（`const/4 v2, 1`），完整保留 `invoke-interface → move-result → return` 结构，并加断言自检 |
| 3 | `CryptoUtils.masterKey` 没有任何 `<clinit>` 初始化，恒为 `null`；`encrypt/decrypt` 读它传给 `deriveKey()`，后者 `key.getBytes()` 直接 NPE | `CryptoUtils.<clinit>` 只有 `return-void`；`deriveKey` 首条即 `invoke-virtual v2, "UTF-8", getBytes` | 把 `encrypt`/`decrypt` 中的 `sget-object masterKey`（4 字节）等长替换为 `const-string v?, "YUegChat"`（4 字节），默认密钥确定性且非空 |

> 修补顺序坑：`const/4` 编码是 `0x12 B|A`，**低 nibble 是寄存器、高 nibble 是立即数**。
> `const/4 v2, 1` 必须是 `12 12`；写成 `12 21` 会变成 `const/4 v1, 2`，
> 把 `"is_logged_in"` 字符串寄存器污染成整数，必然崩。脚本里对此有输出级断言。

## 二、外发面与凭据（已清理）

| 项 | 原值 | v2 处置 |
|---|---|---|
| 后端域名 | `http(s)://yuegchat.huanyu1823.asia`、`.../api/app_sync` | 等长替换为 `127.0.0.1` + 无效路径 |
| SMTP 主机 | `smtp.qq.com` | `127.0.0.1:0`（端口 465 连不上） |
| 发件邮箱 | `3013884522@qq.com`（3 处，含 `MAIL FROM` / `From:` 头） | `nobody1@127.0.0.1` |
| **QQ 邮箱授权码** | `hhladujqovzvdfih` | **`0000000000000000`**（v1 漏网，v2 补上） |
| 验证码接口 | `/api/auth/send_code` | `/api/auth/disabled_` |
| 注册接口 | `/api/auth/register` | `/api/auth/local___` |

自查断言：以上 6 类字符串在修补后 dex 中**残留计数均为 0**。

## 三、静态检查中确认"不是问题"的项

- `invoke` 返回非 void 却未接 `move-result`：原 dex 有 10,116 处，是 D8 正常生成（丢弃返回值），
  不是 verifier 错误，不能当 bug 修
- `ApiClient.get/post` 把请求放进 `AsyncTask`，`ApiClient$1/$2.doInBackground` 含 try/catch，
  域名指向 127.0.0.1 后只会连接失败，不会崩进程
- `EmailSender$1.doInBackground` 有 `EncodedCatchHandlerList`，SMTP 主机失效后异常被捕获
- `DatabaseHelper.getUserByAccount` 返回空 Cursor 的路径，`HomeActivity.loadUserInfo` 已判
  `moveToFirst()` 并保留 `currentAccount` 作兜底，不会 NPE
- `Application` 子类 `App.onCreate` 只建通知渠道，无网络/账号依赖
- `usesCleartextTraffic="true"` 与 `INTERNET` 权限保留未动：插件系统 `httpGet/httpPost` 仍需要；
  实际外发地址已全部指向 127.0.0.1

## 四、Dex 头与打包（易错点）

1. 重算顺序：先 SHA-1 signature（`data[32:]` 写入 `12:32`），再 Adler-32 checksum
   （`data[12:]`，覆盖 signature 字段）。顺序反了会报 `Wrong Adler32 checksum for DEX file!`
2. `resources.arsc` / `classes.dex` / `AndroidManifest.xml` 必须 STORED 且按 4 字节对齐，
   用 ZIP extra 字段补 padding
3. 必须丢弃上游 `META-INF/TESTKEY.*`（AOSP 公开 debug 签名），再用固定密钥重签
4. apksigner 在某些 overlay 文件系统读约 20MB 的 zip 会 `Input/output error`，
   脚本已做"复制到临时目录实体化后重试"的兜底

## 五、遗留限制（如实说明）

- 原始 Java 工程丢失，只能做 Dex 级补丁；后续建议转 smali 工程或重写
- 本地访客身份是 `"YUegChat"`，`users` 表里没有对应记录，涉及按账号查库的功能返回空数据，
  不会崩但也没有历史数据
- `CryptoUtils.decrypt` 对畸形 Base64/密文仍无 try/catch，导入格式错误的旧消息可能抛异常；
  该路径只在本地库已有消息时触发
- 未做真机运行测试；以上为静态分析与字节码级验证


---

# v3 修订：为什么前两版还是闪退，这版改了什么

## 复盘
v1/v2 都在"猜哪个变量为空"，属于静态推测，没有真机崩溃栈。
v3 把 `HomeActivity.onCreate` 的 **try/catch 结构**解析出来了：

- `tries_size = 1`，`try` 覆盖 code units `[6, 236]`（绝对 3013840..3014302），
  也就是**几乎整个 UI 构建流程**
- catch handler 在 code unit 238（绝对 3014304）：
  `Toast "加载失败，请重试" → show() → finish() → return-void`

**结论**：try 块里任何一步抛异常（哪怕只是某个 TextView 的 check-cast），
都会被吞掉、弹一句"加载失败"然后 `finish()`。SplashActivity 是 `noHistory`，
于是用户看到的就是"一打开就闪退、进不去 app"。这解释了为什么单纯补账号、
补密钥都不够 —— **只要构建链路上还有一处异常，就会被这个函数主动退出**。

## v3 处置
1. **兜底（关键）**：把 `onCreate` 里两处 `invoke-virtual {v7}, HomeActivity.finish()V`
   （`6e 10 24 8a 07 00`，6 字节）改成 3 个 `nop`：
   - 空账号分支的 `finish`（绝对 3014296）
   - catch 异常分支的 `finish`（绝对 3014322）

   现在即使构建中途抛异常，Activity 也**不会退出**：已构建的部分界面留在屏幕上，
   弹一句"加载失败，请重试"，随后 `onResume()` 还会走一轮自带 try/catch 的
   `loadUserInfo` + 7 个 `refreshXxx` 刷新数据。
2. **本地身份改成 app 原生格式**：`getAccountId()` / `getUsername()` 默认值由
   `"YUegChat"` 改为 `"teg00000000"`（复用 dex 里已有的字符串，索引 35713）。
   依据：`AccountGenerator.generateNextAccountId()` 用 `teg` 前缀 + `%08d` 生成账号
   并对后缀做 `Integer.parseInt`，说明账号是有格式的；用原生格式能避免任何对
   账号字符串做解析/拼接的地方出问题。
3. `CryptoUtils.encrypt/decrypt` 的默认密钥同样指向 `teg00000000`。
4. 保留 v2 的免注册登录判定、后端/邮件/凭据清理。

## 自查
- `onCreate` 剩余 `HomeActivity;->finish()V` 调用 **0**，`nop` 数 **6**
- `isLoggedIn()` 指令结构完整（`invoke-interface → move-result → return`）
- 6 类外发常量/凭据残留计数均为 0
- dex SHA-1 signature 与 Adler-32 checksum 正确，androguard 重新解析通过
- apksigner verify：v1/v2/v3 通过；证书 SHA256 `bb9ed397…d72e` 与历次一致
- 仓库脚本复现产物与发布 APK 内 `classes.dex` SHA256 完全一致

## 诊断对照包
同时提供 `YUegChat-诊断对照包-原始dex.apk`：**dex 完全未修补**（与仓库 `source/` 里的
原始 classes.dex 逐字节相同），只是重新打包 + 同一密钥签名。用途是二分定位：

- 对照包能进登录页、v3 不能 → 问题在我的 Dex 补丁
- 两个都闪退 → 问题与补丁无关，属于重打包 / 签名 / 该 ROM 兼容性
- 对照包闪退、v3 能进 → 上游原包本身在该系统上有兼容问题

## 仍然的限制
未做真机运行测试；静态分析无法替代 logcat 崩溃栈。若 v3 仍进不去，
请抓一次 `adb logcat -b crash`（或用 Shizuku/rish 在手机上取 `logcat -d | grep -i yueg`），
有了真实堆栈就能一次定位，不必再逐版猜。
