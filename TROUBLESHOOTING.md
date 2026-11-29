# 排障

## 5099 打不开

```text
SnowLuma 没启动 / 被防火墙拦 / 端口被占
先看进程，再看日志
```

## 3000/3001 连不上

```text
端口没监听 → SnowLuma 没配 OneBot
端口监听但 401 → token 不对
```

## QQ 不回

```text
先看 OneBot 有没有事件
再看 Coopanion 有没有收到
最后才怀疑模型
```

## 模型 401/403

```text
Key 错 / Base URL 错 / 没余额
```

## 语音不出声

```text
TTS 服务 5000 没起
文本超过 maxChars
Fish key 失效
```

## 风控/验证

```text
停自动化
只用小号
按 QQ 提示验证
不要连续换桥/换 IP
```

## 新设备安全验证

```text
扫码/短信只能在手机做
自动化绕不过
操作者必须在机器旁
```

## QQ 重启后私聊不回、群正常

```text
SnowLuma 走了 reconnect，只恢复群/戳一戳
杀 QQ 主进程重开，让它重新 loadModuleManual
热重载通常无效：命名管道仍在
```

## private-message reporting unavailable

```text
这是假警报
私聊可能仍正常
读 SnowLuma messages.db 看 post_type：
  message = 入站
  message_sent = 机器人自己发的
```

## 关掉 DSH 后，Coo 一直“等不到连接”

不是人格问题，是 Coo 的模型/桥还挂在 DSH 上。

判断：

```text
DSH 开着 → Coo 能回
DSH 关掉 → Coo 等连接
```

说明 Coo 用的不是自己的模型 provider，而是：

```text
DSH 的本地 agent / bridge
某个本地端口
DSH 代管的 API 连接
```

修法：

```text
1. Coo 设置 → 模型提供商
   填自己的 Base URL + API Key + Model
2. 关掉 DSH 相关的 bridge/relay
3. 重启 Coo
4. 关 DSH，再测
```

如果 Coo 里没有独立 Key：

```text
要么 DSH 一直开着
要么给 Coo 单独配一个模型 API
```

## DSH 有完全权限，但不能下载/解压/启动

不是权限，是工具。

```text
只有 read/read_image/cg/working_directory
没有 ops_bash/shell/exec
```

修：

```text
设置 → 工具/插件 → 开 ops_bash/Bash/命令执行
或换“干活档”/新建允许执行的会话
验证：echo ok
```

不要用完全权限代替执行工具。
