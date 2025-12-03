#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Telasoluna Login System - Python Flask Implementation
用于演示的轻量级 Web 服务器（不需要 Java/Maven）
"""

from flask import Flask, render_template, request, session, redirect, url_for
from werkzeug.security import generate_password_hash, check_password_hash
import sqlite3
import os
from datetime import datetime

app = Flask(__name__)
app.secret_key = 'your-secret-key-change-me'

# 数据库配置
DB_PATH = 'telasoluna.db'

def init_db():
    """初始化数据库"""
    if os.path.exists(DB_PATH):
        return
    
    conn = sqlite3.connect(DB_PATH)
    cursor = conn.cursor()
    
    # 创建用户表
    cursor.execute('''
        CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT UNIQUE NOT NULL,
            password TEXT NOT NULL,
            email TEXT NOT NULL,
            enabled BOOLEAN DEFAULT 1,
            created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # 插入示例用户 (password: password123)
    admin_pwd = generate_password_hash('password123')
    user_pwd = generate_password_hash('password123')
    
    cursor.execute('''
        INSERT INTO users (username, password, email, enabled)
        VALUES (?, ?, ?, ?)
    ''', ('admin', admin_pwd, 'admin@example.com', 1))
    
    cursor.execute('''
        INSERT INTO users (username, password, email, enabled)
        VALUES (?, ?, ?, ?)
    ''', ('user', user_pwd, 'user@example.com', 1))
    
    conn.commit()
    conn.close()
    print("✓ 数据库初始化完成")

def get_user_by_username(username):
    """根据用户名查询用户"""
    conn = sqlite3.connect(DB_PATH)
    cursor = conn.cursor()
    cursor.execute('SELECT * FROM users WHERE username = ?', (username,))
    row = cursor.fetchone()
    conn.close()
    
    if row:
        return {
            'id': row[0],
            'username': row[1],
            'password': row[2],
            'email': row[3],
            'enabled': row[4],
            'created_date': row[5]
        }
    return None

@app.route('/')
def home():
    """首页"""
    return '''
    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="UTF-8">
        <title>Telasoluna - Home</title>
        <style>
            body { font-family: Arial; margin: 0; padding: 20px; background: #f5f5f5; }
            .container { max-width: 800px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; }
            h1 { color: #333; }
            a { color: #667eea; text-decoration: none; }
            a:hover { text-decoration: underline; }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>欢迎使用 Telasoluna 登录系统</h1>
            <p>这是一个基于 Python Flask 的 Telasoluna 登录系统演示。</p>
            <p><a href="/auth/login">点击这里进行登录</a></p>
            <hr>
            <h3>默认测试账户：</h3>
            <ul>
                <li>用户名：admin &nbsp; 密码：password123</li>
                <li>用户名：user &nbsp; 密码：password123</li>
            </ul>
        </div>
    </body>
    </html>
    '''

@app.route('/auth/login', methods=['GET', 'POST'])
def login():
    """登录页面和登录处理"""
    if request.method == 'POST':
        username = request.form.get('username')
        password = request.form.get('password')
        error = None
        
        if not username:
            error = '请输入用户名'
        elif not password:
            error = '请输入密码'
        
        if error is None:
            user = get_user_by_username(username)
            
            if user is None:
                error = '用户名或密码错误'
            elif not user['enabled']:
                error = '该账户已被禁用'
            elif not check_password_hash(user['password'], password):
                error = '用户名或密码错误'
            
            if error is None:
                # 登录成功
                session.clear()
                session['user_id'] = user['id']
                session['username'] = user['username']
                session['email'] = user['email']
                return redirect(url_for('dashboard'))
        
        return render_template('login.html', error=error, username=username)
    
    return render_template('login.html')

@app.route('/dashboard')
def dashboard():
    """用户仪表板（受保护页面）"""
    if 'user_id' not in session:
        return redirect(url_for('login'))
    
    user = get_user_by_username(session['username'])
    if not user:
        session.clear()
        return redirect(url_for('login'))
    
    return render_template('dashboard.html', user=user)

@app.route('/auth/logout')
def logout():
    """登出"""
    session.clear()
    return redirect(url_for('login'))

if __name__ == '__main__':
    # 初始化数据库
    init_db()
    
    print("\n" + "="*50)
    print("Telasoluna 登录系统 - Python Flask 版")
    print("="*50)
    print("\n✓ 应用启动成功!")
    print("\n访问地址: http://localhost:5000")
    print("登录页面: http://localhost:5000/auth/login")
    print("\n默认账户:")
    print("  用户名: admin    密码: password123")
    print("  用户名: user     密码: password123")
    print("\n" + "="*50 + "\n")
    
    # 启动 Flask 开发服务器
    app.run(debug=True, host='localhost', port=5000)
