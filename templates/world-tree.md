# 世界树最小字段

```yaml
claim: 这条记忆在说什么
kind: fact | record | narrative | guess
source: 谁说的 / 哪份文件
date: 2026-11-28
confidence: confirmed | observed | guessed
status: active | stale | sealed | quarantined
scope: private | group:<id> | global
```

最小规则：

```text
guess 不参与事实回答
sealed/quarantined 不参与检索
stale 只提示，不直接当现状
```
