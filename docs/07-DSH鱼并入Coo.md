# 已有 DSH 鱼，怎么并进 Coo

> 目标：**一条鱼**。Coo 当身体和 QQ，DSH 只当编辑器/工具，不再单独接 QQ。

## 先判断现在是不是两条鱼

```text
DSH 直连 QQ：一个脑子在回 QQ
Coo 桌宠：另一个脑子在桌面上说话
```

如果两边都接同一个 QQ，就是两条鱼，会抢消息。  
先停掉 DSH 的 QQ 链路，再让 Coo 接。

## 第一步：停 DSH 的 QQ

```text
关掉 Aurabot 的 QQ 连接
或断开它到 OneBot 3001 的 WS
确认 QQ 里发消息，只有 Coo 回
```

不要两个同时接。

## 第二步：让 Coo 接 QQ

在 Coo 的 QQ World 里填：

```text
OneBot WS: ws://127.0.0.1:3001
OneBot HTTP: http://127.0.0.1:3000
accessToken: 你的本地 token
```

只启用一个 QQ World。  
私聊先只接主人，群先不进。

## 第三步：迁人格，不迁 DSH 助手提示词

理工味通常来自：

```text
DSH 的助手提示词
工具使用规则
“先分析、再给方案”的工程腔
```

这些**不要**倒进鱼的人格。

只迁：

```text
名字 / 身份 / 性格 / 说话方式
关系 / 边界 / 隐私
最终人格
```

放：

```text
workspace/CONSTITUTION.md
workspace/PARTNER.md
```

参考：

```text
docs/06-Coopanion替换人设.md
```

## 第四步：迁记忆

只迁“鱼记得的东西”：

```text
library/index.md
library/人物/
library/事件/
library/规则/
library/参考/
```

不要迁：

```text
DSH 的工程日志
代码上下文
工具调用记录
```

## 第五步：重启验收

```text
[ ] QQ 私聊只有 Coo 回
[ ] 桌宠和 QQ 是同一套人格
[ ] 她叫自己的名字，不叫 DSH
[ ] 不主动讲工程/代码
[ ] 重启后还认主人
```

## 常见错

```text
Coo 和 DSH 同时接 QQ → 两条鱼
把 DSH 系统提示词贴进 CONSTITUTION → 理工味
只迁人格不迁记忆 → 像但没经历
只迁记忆不迁人格 → 记得但不像
```

## 一句话

```text
DSH 是编辑器，Coo 是身体和嘴。
鱼的人格和记忆进 Coo，DSH 的工程提示词不要进。
```
