#!/usr/bin/env pwsh
# Telasoluna 应用启动脚本

$projectDir = "C:\java\telasoluna-app"
$mavenHome = "C:\java\Maven"
$javaHome = "C:\java\jdk"

# 设置环境变量
$env:JAVA_HOME = $javaHome
$env:M2_HOME = $mavenHome
$env:PATH = "$mavenHome\bin;$env:PATH"

# 进入项目目录
Set-Location $projectDir

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "启动 Telasoluna 登录系统" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# 清理旧的 Tomcat 进程
Write-Host "检查旧进程..." -ForegroundColor Yellow
Get-Process java -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2

# 启动应用
Write-Host "启动应用..." -ForegroundColor Yellow
Write-Host ""

& "$mavenHome\bin\mvn.cmd" clean tomcat7:run-war -DskipTests

Write-Host ""
Write-Host "应用已停止" -ForegroundColor Yellow
