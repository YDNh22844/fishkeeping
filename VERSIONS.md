# 版本与校验（本机实测）

> 只写能验证的。没有官方资产的版本，不编哈希。

## Coopanion

```text
版本：0.2.25
文件：Coopanion-Setup-0.2.25.exe
大小：176,206,316 字节
SHA256：F7FEDBA8CFF021496AEE0F3BFE15770AA65DCFCE6BBF579026687C3C7E797205
```

## SnowLuma

```text
本地 zip：SnowLuma.zip（放在你的下载目录）
zip 内版本：@snowluma/runtime 2.2.0
安装后 runtime：2.2.1（本地实际报的版本）
大小：42,992,258 字节
SHA256：4E293F1E4452C9AE0D8A8D4F065DEA8A170CA64502F2D6D4BFF8F92A826B5F75
```

说明：

```text
截图里出现过 2.2.4，但本机 zip 实际是 2.2.0，安装目录报 2.2.1。
不要拿 2.2.4 的哈希来校验 2.2.0 的包。
官方 v2.4.2 资产当前拿不到，所以不写它的 SHA256。
```

## 校验方法

```powershell
Get-FileHash .\Coopanion-Setup-0.2.25.exe -Algorithm SHA256
Get-FileHash .\SnowLuma.zip -Algorithm SHA256
```

## 外部测试环境

```text
SnowLuma 2.4.2 注入 QQNT 9.9.30-48762
Windows 11 Pro
DSH Desktop
```

这是另一位测试者的环境，没有本机 zip 哈希；不要和本机 2.2.0/2.2.1 混用。
