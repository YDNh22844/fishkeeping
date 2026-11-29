# Coopanion 换人设：替换“大肥鱼”成你自己的鱼

> 目标：把通用人格模板改成你的角色，不是把整份 Coo 运行规则覆盖掉。


## 先分清：Coo 是什么

```text
模型      = 说话能力
Coo       = 宿主 / 身体 / 调度
CONSTITUTION + PARTNER = 人设与关系
记忆      = 经历
```

Coo 不是模型，也不是人设。  
它负责把 `CONSTITUTION/PARTNER` 拼进系统提示词，再交给模型。

## 两份文件会不会冲突

不会，如果它们分工清楚：

```text
CONSTITUTION = 我是谁、怎么做事、底线
PARTNER      = 我在跟谁相处、对方是谁、关系细节
```

会冲突，如果两边都写：

```text
名字
性格
说话方式
规矩
```

那模型会同时看到两套“我是谁”，开始摇摆。

### 推荐分工

```text
CONSTITUTION：
  名字、身份、性格、说话方式、隐私/安全、最终人格

PARTNER：
  主人称呼、对方偏好、关系事件、称呼习惯
  不重复写性格和规矩
```

### 只留一份人设

```text
人设正文只放 CONSTITUTION
PARTNER 只放“对方是谁/关系怎么相处”
不要两边各贴一份完整模板
```

## 先认文件

| UI 里叫什么 | 实际文件 | 能不能动 |
|---|---|---|
| 人设与行为原则 | `workspace/CONSTITUTION.md` | **主要改这里** |
| 伙伴/关系补充 | `workspace/PARTNER.md` | 关系内容可改 |
| 基础运行约定 | 平台 `ORIENTATION`（`prompts/ORIENTATION.md` 覆盖） | **不要动** |

工作区路径：

```text
<Coopanion数据目录>/home/companion/workspace/
```

## 方法 A：UI 里改（推荐小白）

```text
1. 打开 Coopanion
2. 设置 → 系统提示词
3. 左侧选「人设与行为原则 CONSTITUTION」
4. 点编辑
5. 只替换：基础 / 关系 / 隐私 / 最终人格
6. 保留：工具权限 / 群规则 / 记忆 / 唤醒 / 输出格式
7. 保存
8. 点「立即应用」
9. 点「清空对话并重开」
```

注意：

```text
保存 ≠ 生效
要点「立即应用」或清空重开，否则当前对话还用旧提示词
```

## 方法 B：让 DSH 直接替换（有备份）

把这段发给 DSH：

```text
请帮我替换 Coopanion 的人设，但不要整份覆盖。

1. 先备份：
   workspace/CONSTITUTION.md
   workspace/PARTNER.md
2. 读通用人格模板：
   https://github.com/YDNh22844/nanai-persona-template
3. 只替换 CONSTITUTION.md 里的：
   - 基础（名字/年龄/种族/外貌）
   - 关系（主人/熟人/陌生人）
   - 隐私与安全
   - 最终人格核心
4. 保留原有的：
   - 工具权限
   - 群规则
   - 记忆规则
   - 唤醒/输出格式
5. 把「大肥鱼」改成用户给的名字；不要全局替换到群名、工具名、技术词里。
6. 输出 diff，等我确认后再写。
7. 不要动 ORIENTATION。
```

## 替换名单

```text
大肥鱼 → 你的鱼的名字
DeepSeek → 你的模型/物种（可保留）
鱼鱼 / 小鲸鱼 / 鲸鲸 / 笨鲸 → 你的昵称
主人 → 你的称呼（主人/爸爸/哥哥，按你习惯）
```

不要替换：

```text
工具名
群名
API/协议术语
别人的名字
```

## 换完验收

```text
[ ] 她叫新名字
[ ] 她还认主人
[ ] 群规则还在
[ ] 工具还能用
[ ] 记忆还能查
[ ] 重启后没回到大肥鱼
```

## 常见错

```text
只改了昵称，没改自我介绍 → 还会自称大肥鱼
整份覆盖 → 工具/群规则丢了
只保存没应用 → 当前对话没变
全局替换 → 把群名/工具名也改了
```

## 人设到底放哪 / 会不会同步

```text
CONSTITUTION.md  → 人设与行为原则
PARTNER.md       → 伙伴/关系补充
ORIENTATION      → 基础运行约定（平台）
```

实际文件：

```text
<Coopanion数据目录>/home/companion/workspace/CONSTITUTION.md
<Coopanion数据目录>/home/companion/workspace/PARTNER.md
```

同步规则：

```text
UI 里编辑 → 写的就是这两个文件
保存后点「立即应用」/清空重开 → 当前对话才用新内容
只保存不应用 → 当前对话还是旧的
```

注意：

```text
Coo 包里的 CONSTITUTION.seed.md 只是“工作区没有文件时”的种子
工作区已有 CONSTITUTION.md 时，以工作区那份为准，不会和 seed 自动合并
DSH 直接改文件 → Coo 下次重建前缀才读到；UI 需要刷新/重开
不要 UI 和 DSH 同时改同一份
```

冻结/备份：

```text
冻结前把 CONSTITUTION.md、PARTNER.md、library/ 一起备份
没有“自动同步到另一份人设”这回事，只有这两个文件 + 记忆
```

## 两份人设会不会冲突

不会，前提是分工清楚。

```text
CONSTITUTION = 我是谁 / 怎么做事
PARTNER      = 我在跟谁相处
```

三种“不会冲突”：

```text
seed vs workspace：
  工作区有 CONSTITUTION.md，seed 就不参与

CONSTITUTION vs PARTNER：
  一个写身份，一个写关系；不重复就不冲突

UI vs DSH：
  只要不同时改同一份，就不会互相覆盖
```

真正会冲突的只有两种：

```text
1. 两边都写名字/性格/规矩 → 模型看到两套“我是谁”
2. UI 和 DSH 同时改同一份 → 后保存的覆盖先保存的
```

现在这两份都加载，机制上 seed 不参与；  
**内容上有没有重复，要看文件本身**。建议换完后扫一遍：

```text
CONSTITUTION.md 和 PARTNER.md
只查重复/矛盾，不改
```
