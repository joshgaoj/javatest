@echo off
REM Telasoluna 登录系统 - Python Flask 版本启动脚本
REM 只需双击此文件运行

setlocal enabledelayedexpansion

echo.
echo ================================================
echo     Telasoluna 登录系统启动
echo ================================================
echo.

REM 检查 Python
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python 未安装或不在 PATH 中
    echo.
    echo 请从以下地址下载并安装 Python 3.8+:
    echo https://www.python.org/downloads/
    echo.
    pause
    exit /b 1
)

echo ✓ Python 已就绪
echo.

REM 检查并安装 Flask
echo 检查 Flask...
python -c "import flask" >nul 2>&1
if %errorlevel% neq 0 (
    echo 正在安装 Flask...
    pip install flask >nul 2>&1
    if %errorlevel% neq 0 (
        echo ERROR: Flask 安装失败
        pause
        exit /b 1
    )
)

echo ✓ Flask 已安装
echo.

REM 启动应用
echo ================================================
echo     应用启动中...
echo ================================================
echo.
echo 访问地址: http://localhost:5000
echo.
echo 登录账户:
echo   用户名: admin    密码: password123
echo   用户名: user     密码: password123
echo.
echo 关闭此窗口或按 Ctrl+C 停止应用
echo.
echo ================================================
echo.

python app.py

pause
