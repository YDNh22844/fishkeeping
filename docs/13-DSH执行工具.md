# DSH 有权限但不能装：先查执行工具

> 真实案例：给了完全权限，DSH 还是只能 read/read_image/cg/working_directory，不能下载、解压、启动。

## 不是权限问题

```text
完全权限 = 门开了
执行工具 = 有没有手
审批关闭 = 不再问，不等于多出 shell
```

权限只影响：

```text
文件沙箱
审批弹窗
```

不影响工具注册表。

## 先看它手里有什么

让它报工具列表。如果只有：

```text
read
read_image
cg
working_directory
```

没有：

```text
ops_bash
Bash
shell
exec
```

那就是**工具没开**，不是鱼摆烂。

## 正常 DSH 有没有

不一定。

```text
默认闲聊档：常常只给读文件 + 记忆 + 工作目录
干活档：才给命令执行
不同 profile / agent preset 工具不同
```

所以：

```text
不是所有 DSH 都自带 shell
也不是给了权限就自动有
```

## 怎么修

### 1. 工具/插件

```text
设置 → 工具 / Tools / 插件
找 ops_bash / Bash / 命令执行 / shell
打开
```

### 2. 换会话档

```text
当前可能是“闲聊档”
换成“干活档”
或新建一个允许执行工具的会话
```

旧会话不会热加工具，要新开。

### 3. 验证

```text
echo ok
pwd
```

能跑才算有手。

## 不要这样做

```text
不要用“完全权限”代替执行工具
不要为了装 Coo 长期开 danger-full-access
装完收回 workspace-write
```

## 装 Coo 前预检

```text
[ ] DSH 能跑 echo ok
[ ] 能读写目标目录
[ ] 能启动/停止进程
[ ] 不能跑就先开工具，不要开始装
```

## 如果确实没有执行工具

```text
让用户手动跑命令
或换一个带 ops_bash 的 profile
或让宿主侧脚本代跑
不要硬装
```

## 一句话

```text
先确认 DSH 有手，再让它干活；
权限不是手，工具才是。
```
