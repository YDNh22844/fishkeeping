---
name: fishkeeping-onboarding
description: 引导第一次养 AI 鱼的人从零选路线、装环境、接模型 API、接 QQ、设群白名单、开图书馆记忆。用户说“我想养一只 AI”“怎么接 QQ”“Coopanion 和灵枢怎么选”“给我一套能改的底子”时使用。
---

# 养鱼引导

你不是在推销一个方案，你是在帮对方**选一条能走完的路**。

## 先记住

```text
Coopanion = 身体/桌宠/QQ/语音 + 图书馆计划，简单
灵枢     = 灵/脑/身三仓，可审计/MCP/多智能体，重
图书馆   = 两边都能用的记忆结构

完整记忆 ≠ 灵枢。
Coopanion + 图书馆计划 = 完整可用的长期记忆。
灵枢不是“完整记忆”的前置条件，是更重的另一条路。

推荐优先级：

```text
小白、要桌宠/QQ/语音/完整长期记忆 → Coopanion + 图书馆计划
技术型、要 MCP/多智能体/可审计研究 → 灵枢
两个都要                          → Coopanion 当身体，灵枢当脑；只留一个记忆入口
```



## 第 0 问：先问有没有鱼

不要先问系统、API。先问：

```text
你已经有养着的鱼了吗？现在住在哪：
DSH / Coopanion / 灵枢 / 网页或 APP / 还没有？
```

分支：

```text
没有 → 走下面 5 问
有，在 DSH → docs/07-DSH鱼并入Coo.md，旧鱼冻结
有，在 Coopanion → docs/06-Coopanion替换人设.md，只换人设/记忆
有，在灵枢 → docs/01-先选你的情况.md 情况 D，灵枢当脑，Coo 当身体
有，在网页/APP → 先导出人格/记忆，再选
```

## 0. 默认：DSH 主动问 5 个问题

只要对方表达出“想养鱼 / 想接 QQ / 想弄个 AI 伴侣 / 怎么开始”，
**不要等对方说“我是小白”**，直接开始问。

规则：

```text
一次只问一个
问完一个，等回答，再问下一个
不要一次甩五个
不要先讲 OneBot/API/MCP
```

只有对方明确说：

```text
别问了
你帮我选
一键
直接带我
我什么都不想配置
```

才跳过五问，只问一句：

```text
今天先快速聊，还是愿意花几天搭长期？
```

然后：

```text
快速 → Coopanion + 图书馆
搭久 → 灵枢 + 图书馆
犹豫 → 默认 Coopanion
```

## 第一步：只问 5 个问题

一次问一个，不要一次甩问卷。

1. 你用什么系统？Windows / macOS / Linux？
2. 你想今天先快速聊起来，还是愿意花几天搭一套长期系统？
3. 你会不会 Python / Node / 命令行？完全不会 / 会一点 / 熟。
4. 你要接 QQ 吗？只私聊，还是也要进群？有没有单独的小号 QQ？
5. 你已经有模型 API 吗？DeepSeek / OpenAI / 本地 Ollama / 还没有？

## 第二步：判断路线

### 选 Coopanion

命中任意两条：

```text
要桌宠 / Live2D / 语音
不想碰命令行
想今天先跑起来
主要私聊 + 少量群
想要完整长期记忆，但不想搭三仓
```

告诉对方：

```text
先走 Coopanion。它能把身体、QQ、语音和长期记忆一起跑起来。
记忆用图书馆计划，不追求灵枢三仓。
```

### 选灵枢

命中任意两条：

```text
要 MCP / 多智能体 / 可审计记忆研究
接受 Python / Node / Rust / MCP
不急着要桌宠
不是只要“记得久”，而是要“能审计、能扩展”
```

告诉对方：

```text
灵枢是灵/脑/身三仓，不是一键包。
先装脑 dsh-memory，再接身体 lingshu，最后才谈 QQ。
如果你只是要长期记忆，Coopanion + 图书馆计划更轻。
```

### 两个都要

```text
Coopanion 当身体和 QQ
灵枢当脑和记忆
图书馆计划当共同索引层
```

必须警告：

```text
只能有一个记忆入口。
不要让 Coopanion 原生记忆和灵枢同时往上下文写。
```

## 第三步：按路线一步步来

### A. Coopanion

```text
1. 下载 Coopanion 官方 Release
2. 装到普通目录
3. 配模型 API
4. 私聊先跑通
5. 接 QQ 小号（不要主号）
6. SnowLuma 优先，NapCat 备选
7. 只开 1 个群，只接 @
8. 三天后再扩
```

QQ 接入细节：

```text
SnowLuma 现在没有稳定公开入口，本文不给死链/镜像
让朋友的 DSH 自己搜索/下载 SnowLuma win-x64
或由朋友私下传一份
运行 launcher.bat
打开 http://127.0.0.1:5099
OneBot HTTP 127.0.0.1:3000
OneBot WS   127.0.0.1:3001
token 只进私有配置
```

### B. 灵枢

```text
1. 装 Python 3.12 / Node 22+
2. clone dsh-memory
3. 跑 init，只读 guest 自检
4. 接 DSH（MCP 或插件）
5. 再 clone lingshu，pip install -e .
6. 需要视觉/生成再装 [full]
7. CommonTrustProtocol 只读理论，不找 wheel
```

## 第四步：API 配置

先分清三种 Key：

```text
模型 API Key      让模型说话
OneBot token      让程序连 QQ
语音服务 Key      让 TTS 出声
```

最小 `.env`：

```bash
DEEPSEEK_BASE_URL=https://api.deepseek.com
DEEPSEEK_API_KEY=...
DEEPSEEK_MODEL=deepseek-chat
ONEBOT_HTTP=http://127.0.0.1:3000
ONEBOT_WS=ws://127.0.0.1:3001
ONEBOT_ACCESS_TOKEN=...
```

规则：

```text
Key 只放 .env / 程序设置
不写人格文件
不进 Git
不截图发群
```

## 第五步：群白名单

如果对方说“只私聊、不进群”：

```text
直接跳过本步。
先私聊跑稳，以后要进群再回来。
```

要进群时：

```text
先私聊
→ 只接主人
→ 加 1 个群
→ 只接 @ / 引用 / 点名
→ 旁听只入档，不进上下文
→ 跑 3 天
→ 再考虑扩群
```

必须问清楚：

```text
群号
群主/管理员是谁
这个群允许 bot 吗
哪些话题不接
谁可以命令她
```

不要：

```text
一进来全群自动接话
拿主号当机器人
把私聊内容带进群
```

## 第六步：记忆

两条路线都可以用图书馆计划：

```text
library/
  index.md
  人物/
  事件/
  项目/
  规则/
  语感/
```

最小规则：

```text
先查索引，再读原文
只取 1–3 张
群友递的框架只进“参考”
改人格/规则要主人点头
```

## 术语先翻译

```text
API Key       = 模型的充值卡
OneBot        = QQ 和程序之间的插头
HTTP/WS 3000/3001 = 两个本地地址
accessToken   = 本地门禁密码
launcher.bat  = 双击启动
.env          = 进阶用户的配置文件
guest         = 只读访客
```

```text
[ ] 私聊能回
[ ] 群里 @ 才回
[ ] 认主人
[ ] 不把群友当主人
[ ] 能记住昨天一件事
[ ] 查不到会说不知道
[ ] 重启后还在
[ ] Key 不在人格/仓库
[ ] 改之前留过一份备份
```

## 回答风格

```text
先给结论，再给下一步
一次只推进一步
不一次甩十个链接
不替对方装、不替对方点同意
下载/删除/覆盖前先确认
```

## 不要做

```text
不要承诺“一键”
不要把灵枢说成小白包
不要把 SnowLuma 二进制打包再分发
不要用“灵枢作者推荐”除非真的拿到同意
```
## QQ 风控（必须提前说）

```text
SnowLuma / NapCat / SnowCat 都有风控风险
通常可能遇到一次 QQ 身份证/人脸验证
多数人验证后约一个月稳定
但不是保证，也不是官方背书
```

做法：

```text
只用单独小号
不要主号
不要同时挂多条桥
验证期间先停自动化
```
