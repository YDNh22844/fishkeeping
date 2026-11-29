# API 配置速查

## 三种 Key 不要混

| Key | 用途 | 放哪 |
|---|---|---|
| 模型 API Key | 让模型说话 | `.env` / 程序设置 |
| OneBot accessToken | 让程序连 QQ 协议端 | Coopanion/DSH 私有配置 |
| Fish Audio Key | 让 TTS 出声 | `.env` / 语音服务私有配置 |

## 最小配置

```bash
cp integrations/api/env.example .env
```

然后只改 `.env`，不要把真实值写进 `README.md`、人格文件或 Git。

## 模型

```text
OpenAI 兼容：Base URL + Key + Model
DeepSeek：https://api.deepseek.com
本地 Ollama：http://127.0.0.1:11434/v1
```

## QQ

```text
SnowLuma OneBot HTTP 127.0.0.1:3000
SnowLuma OneBot WS   127.0.0.1:3001
token 只在 Coopanion/DSH 私有配置
```

## 语音

```text
TTS：POST http://127.0.0.1:5000/tts
ASR：POST http://127.0.0.1:5001/asr
```

TTS 不是模型 API，ASR 也不是 OneBot；三条链路分开配。
