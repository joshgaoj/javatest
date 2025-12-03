# ⚡ 快速启动指南 - 一键启动

## 最简单的启动方式

### 方法 1：双击批处理文件（最简单）

在 `c:\java\telasoluna-app` 目录下，找到 `START.bat` 文件，**双击运行**。

应用会自动启动，然后浏览器会打开登录页面。

---

### 方法 2：使用 PowerShell 命令

打开 PowerShell，输入：

```powershell
cd c:\java\telasoluna-app
python app.py
```

然后打开浏览器访问：`http://localhost:5000`

---

## 登录信息

| 用户名 | 密码 |
|--------|------|
| admin | password123 |
| user | password123 |

---

## 常见问题

### 问题：双击 START.bat 后没有反应

**解决方案：**
1. 确保 Python 已安装（`python --version` 应该输出版本号）
2. 确保 Python 在 PATH 中
3. 尝试用 PowerShell 手动运行

### 问题：无法访问 localhost:5000

**解决方案：**
1. 检查 PowerShell 窗口是否还在运行（如果关闭了，应用就停止了）
2. 查看 PowerShell 输出是否有错误信息
3. 尝试刷新浏览器（Ctrl+F5）

### 问题：登录失败

**解决方案：**
- 确保用户名和密码正确（注意大小写）
- 确认 `telasoluna.db` 文件存在（应该在项目根目录）
- 删除 `telasoluna.db` 重新启动，数据库会自动重建

---

## 停止应用

在 PowerShell 窗口中按 **Ctrl+C**，然后按 Y 确认。

---

## 项目文件说明

```
telasoluna-app/
├── START.bat              ← 双击运行此文件启动应用
├── app.py                 ← Python Flask 应用
├── templates/             ← HTML 模板
│   ├── login.html
│   └── dashboard.html
└── telasoluna.db         ← SQLite 数据库（自动创建）
```

---

## 如果还有问题

查看以下文件获取更详细的说明：
- `START_HERE.md` - 完整使用说明
- `FINAL_SOLUTION.md` - 两个版本对比

---

**现在就启动应用吧！** 🚀
