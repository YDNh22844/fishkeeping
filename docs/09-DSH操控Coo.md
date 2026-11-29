# 让对方的 DSH 操控 Coo

> 目标：小白不用找菜单，DSH 直接改文件、重启、验证。
> 前提：DSH 有本机文件/进程权限；Coo 已安装。

## 能控的

```text
人格：workspace/CONSTITUTION.md
关系：workspace/PARTNER.md
记忆：workspace/library/
配置：home/companion/config.json
模型 provider：config.json 里的 activeProvider
QQ 世界：config.json 里的 worlds.qqbot
启动/停止：Coo 可执行文件 / 启动脚本
日志：data/logs/core.log
控制台：http://127.0.0.1:17788
```

## 不能控/不建议控的

```text
只能点 UI 的按钮
插件市场安装
首次 QQ 登录/新设备验证（必须人做）
Live2D/语音设备选择
```

## 最小控制流程

```text
1. 找 Coo 根目录
2. 备份 workspace + config.json
3. 写 CONSTITUTION/PARTNER
4. 迁 library
5. 改 config.json（模型/QQ）
6. 停 Coo
7. 起 Coo
8. 看 core.log / health
```

## 给 DSH 的控制提示词

```text
请操控本机 Coopanion，不要让用户点菜单。

要求：
1. 先找 Coo 根目录和数据目录，确认路径
2. 备份：
   data/home/companion/workspace/CONSTITUTION.md
   data/home/companion/workspace/PARTNER.md
   data/home/companion/config.json
3. 只改：
   - 人设/关系/记忆
   - 模型 provider
   - QQ world 的 OneBot 地址/token
4. 不要动 ORIENTATION
5. 不要动插件目录
6. 改完停 Coo，再启动
7. 看 core.log 确认“桌宠页面已连接”“QQ 已连”
8. 失败就恢复备份
```

## 必须遵守

```text
一次只让一个写入者
不要 UI 和 DSH 同时改
改前备份
改后重启
重启后验证
```

## 为什么能替代截图

```text
UI 的“保存/立即应用” = 写文件 + 重载/重启
DSH 直接写文件 + 重启，效果一样
```

但：

```text
UI 专属动作（登录、验证、插件安装）仍然要人做
```

## 推荐给小白的方式

```text
让 DSH 配 Coo
用户只做三件：
  1. 确认路径
  2. 手机做新设备验证
  3. 在 QQ 里发一句测试
```

## 一句话

```text
DSH 当安装工，Coo 当身体。
能文件化的 DSH 做，不能文件化的才让用户点。
```
