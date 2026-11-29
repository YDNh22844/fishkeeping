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
