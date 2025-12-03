#!/bin/bash
# Telasoluna Login System - Python Flask 版本
# 快速启动脚本

echo ""
echo "================================================"
echo "Telasoluna 登录系统 - Python Flask 版"
echo "================================================"
echo ""

# 检查 Python 是否安装
if ! command -v python3 &> /dev/null; then
    echo "ERROR: Python3 未安装"
    echo "请从 https://www.python.org 下载并安装 Python 3.8+"
    exit 1
fi

echo "✓ Python 已安装"
python3 --version

# 检查 Flask 是否安装
echo ""
echo "检查 Flask 依赖..."
python3 -c "import flask" 2>/dev/null
if [ $? -ne 0 ]; then
    echo "正在安装 Flask..."
    pip3 install flask
    if [ $? -ne 0 ]; then
        echo "ERROR: Flask 安装失败"
        exit 1
    fi
fi

echo "✓ Flask 已就绪"

# 启动应用
echo ""
echo "================================================"
echo "正在启动 Telasoluna 登录系统..."
echo "================================================"
echo ""
echo "访问地址: http://localhost:5000"
echo "登录页面: http://localhost:5000/auth/login"
echo ""
echo "默认账户:"
echo "  用户名: admin    密码: password123"
echo "  用户名: user     密码: password123"
echo ""
echo "按 Ctrl+C 停止应用"
echo "================================================"
echo ""

python3 app.py
