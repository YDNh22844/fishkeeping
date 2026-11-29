# SnowLuma 接入（Windows x64）

> 不随《养鱼手册》分发 SnowLuma 二进制或源码。
> 本目录只放：校验/解压脚本、版本记录、配置步骤、排障。
> SnowLuma 是 source-available + 自有 EULA，商用/公开分发修改版需授权；使用前读它的 LICENSE / EULA / PRIVACY。

## 为什么选它

```text
自带 OneBot v11（HTTP 3000 / WS 3001）
自带 WebUI（5099）
中文文档全，小白少配一层
```

代价：

```text
注入 QQ 客户端，版本敏感
QQ 更新后可能要先等 SnowLuma 支持
第三方协议端，有封号风险
```

## 安装

官方 Release 当前 404；用维护者提供的本地 `SnowLuma 2.2.0` 完整包（不要公开再分发）。然后：

```powershell
powershell -ExecutionPolicy Bypass -File .\install-snowluma.ps1 -ZipPath "C:\path\SnowLuma-v2.4.2-win-x64.zip"
```

脚本只做：

```text
1. 校验 zip 存在
2. 算 SHA256
3. 解压到 tools\snowluma
4. 记录 SHA256
5. 不启动、不写 QQ 账号、不碰主号
```

## 首次启动

```text
1. 运行 tools\snowluma\launcher.bat
2. 打开 http://127.0.0.1:5099
3. 用启动日志里的初始密码登录
4. 接入 QQ 小号（不要主号）
5. 配置 OneBot：
   HTTP 127.0.0.1:3000
   WS   127.0.0.1:3001
6. 生成 accessToken 后，只写进本地环境变量/私有配置
```

## 接到 DSH / Coopanion

```text
OneBot WS: ws://127.0.0.1:3001
OneBot HTTP: http://127.0.0.1:3000
```

token 只放运行端私有配置；不写人格文件、不截图、不进 Git。

## 如果官方 Release 拿不到

SnowLuma 的公开 Release 可能因版本/仓库状态不可用。  
这时：

```text
1. 用你已有的 SnowLuma 2.2.4/2.4.x 安装包
2. 或者改用 NapCat
3. 不要把来路不明的“SnowLuma 整合包”塞给小白
```

## 备选

```text
NapCat：生态大、文档多，但要自己配 OneBot
SnowCat：兼容选项，不主推
```
