# 群规模板

```yaml
group_id: "123456789"
enabled: true
mode: mention_only   # mention_only | reply_or_mention | observe
allow_topics: []
block_topics: []
owner_is_admin: true
bot_can_speak: true
memory_scope: group
```

规则：

```text
只接 @ / 引用 / 点名
旁听只入档，不进上下文
群里的印象只写这个群
不把私聊带进群
```

进群顺序：

```text
先私聊 → 1 个群 → 只接 @ → 跑 3 天 → 再扩
```
