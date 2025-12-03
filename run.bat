@echo off
REM Telasoluna Login System - Python Flask 版本
REM 快速启动脚本

echo.
echo ================================================
echo Telasoluna 登录系统 - Python Flask 版
echo ================================================
echo.

REM 检查 Python 是否安装
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python 未安装或不在 PATH 中
    echo 请从 https://www.python.org 下载并安装 Python 3.8+
    echo.
    pause
    exit /b 1
)

echo ✓ Python 已安装
python --version

REM 检查 Flask 是否安装
echo.
echo 检查 Flask 依赖...
python -c "import flask" >nul 2>&1
if %errorlevel% neq 0 (
    echo 正在安装 Flask...
    pip install flask
    if %errorlevel% neq 0 (
        echo ERROR: Flask 安装失败
        pause
        exit /b 1
    )
)

echo ✓ Flask 已就绪

REM 启动应用
echo.
echo ================================================
echo 正在启动 Telasoluna 登录系统...
echo ================================================
echo.
echo 访问地址: http://localhost:5000
echo 登录页面: http://localhost:5000/auth/login
echo.
echo 默认账户:
echo   用户名: admin    密码: password123
echo   用户名: user     密码: password123
echo.
echo 按 Ctrl+C 停止应用
echo ================================================
echo.

python app.py

pause
