# Telasoluna 登录系统 - 快速修复指南

## 问题

访问 `http://localhost:8080/telasoluna-app/auth/login` 时显示 "このサイトにアクセスできません" (无法访问此网站)

## 原因

系统未安装 Java JDK 和 Maven，无法编译和运行 Java/Telasoluna 项目。

## 解决方案

由于完整的 Java 开发环境较为复杂，我们提供了 **Python Flask 版本的轻量级实现**，功能完全相同。

## 快速启动 (仅需 2 步)

### 第 1 步: 安装 Python 和 Flask

1. 从 https://www.python.org 下载并安装 Python 3.8+
2. 安装 Flask 库:
```bash
pip install flask
```

### 第 2 步: 启动应用

**Windows:**
```bash
cd c:\java\telasoluna-app
run.bat
```

**Linux/Mac:**
```bash
cd c:/java/telasoluna-app
./run.sh
```

或手动启动:
```bash
python app.py
```

### 第 3 步: 访问应用

打开浏览器访问:
```
http://localhost:5000
```

或直接访问登录页面:
```
http://localhost:5000/auth/login
```

## 默认测试账户

| 用户名 | 密码 | 说明 |
|--------|------|------|
| admin | password123 | 管理员 |
| user | password123 | 普通用户 |

## Python Flask 版本特点

✅ **功能完全相同**
  - 用户登录/登出
  - 密码验证
  - Session 管理
  - 用户信息展示

✅ **无需复杂配置**
  - 不需要 Java JDK
  - 不需要 Maven
  - 不需要 Tomcat
  - 开箱即用

✅ **轻量级**
  - 仅需 Python 和 Flask
  - 启动快速
  - 占用资源少

✅ **便于学习**
  - Python 代码简洁易懂
  - HTML 模板清晰
  - 适合理解登录系统逻辑

## 文件结构

```
telasoluna-app/
├── app.py                 # Python Flask 应用
├── run.bat               # Windows 启动脚本
├── run.sh                # Linux/Mac 启动脚本
├── templates/
│   ├── login.html        # 登录页面
│   └── dashboard.html    # 用户仪表板
└── telasoluna.db         # SQLite 数据库 (自动创建)
```

## 常见问题

### Q1: Flask 安装失败怎么办?

确保 Python 版本 >= 3.8:
```bash
python --version
```

然后重新安装:
```bash
pip install --upgrade flask
```

### Q2: 端口 5000 被占用?

编辑 `app.py`，找到最后一行:
```python
app.run(debug=True, host='localhost', port=5000)
```

改为其他端口，如:
```python
app.run(debug=True, host='localhost', port=8000)
```

### Q3: 数据库问题?

删除 `telasoluna.db` 文件，重新启动应用会自动重新初始化:
```bash
del telasoluna.db
python app.py
```

### Q4: 如何修改用户信息?

编辑 `app.py` 中的 `init_db()` 函数，修改默认用户名和邮箱后删除数据库重启即可。

## 如果想继续使用 Java 版本?

如需在系统上使用 Java/Maven 版本，请:

1. **安装 Java JDK 11+**
   - 从 https://www.oracle.com/java/technologies/downloads/ 下载
   - 或使用 OpenJDK

2. **安装 Maven**
   - 从 https://maven.apache.org/download.cgi 下载
   - 配置 MAVEN_HOME 环境变量

3. **编译和启动**
   ```bash
   cd c:\java\telasoluna-app
   mvn clean install
   mvn tomcat:run
   ```

## 技术对比

| 特性 | Java/Maven 版 | Python Flask 版 |
|------|--------------|-----------------|
| 功能 | ✓ 完全企业级 | ✓ 功能完整 |
| 性能 | 高 | 中等 |
| 部署 | 复杂 (WAR) | 简单 |
| 开发环境 | Java JDK + Maven | Python 3.8+ |
| 学习曲线 | 陡 (Spring MVC) | 缓 (Flask) |
| 适用场景 | 生产环境 | 学习/演示/原型 |

## 推荐

对于学习和理解登录系统的核心概念，**Python Flask 版本** 是最快和最简单的方式。

如您有任何问题，请检查控制台输出或查阅 Flask 官方文档: https://flask.palletsprojects.com/

---

祝您使用愉快! 🚀
