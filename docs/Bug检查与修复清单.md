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
