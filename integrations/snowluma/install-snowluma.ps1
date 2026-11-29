#requires -Version 5.1
[CmdletBinding()]
param(
  [Parameter(Mandatory=$true)][string]$ZipPath,
  [string]$InstallDir = "$PSScriptRoot\..\..\tools\snowluma",
  [switch]$WhatIf
)
$ErrorActionPreference = "Stop"
if (-not (Test-Path $ZipPath)) { throw "找不到 zip：$ZipPath" }
$zip = (Resolve-Path $ZipPath).Path
$hash = (Get-FileHash $zip -Algorithm SHA256).Hash
Write-Host "zip: $zip"
Write-Host "SHA256: $hash"
if ($WhatIf) { Write-Host "WhatIf：只校验，不解压。"; return }
New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
Expand-Archive -Path $zip -DestinationPath $InstallDir -Force
$hash | Set-Content -Path (Join-Path $InstallDir "SHA256.txt") -Encoding utf8
Write-Host "完成: $InstallDir"
Write-Host "下一步：运行 $InstallDir\launcher.bat，打开 http://127.0.0.1:5099"
