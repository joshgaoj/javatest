# Telasoluna 登录系统 - 快速参考指南

## 📋 项目创建完成！

您的 Telasoluna 登录系统已成功创建。以下是快速参考信息。

## 🚀 快速开始 (3 步)

### 第 1 步: 创建数据库
```bash
mysql -u root -p < src/main/resources/db/init.sql
```

### 第 2 步: 编译项目
```bash
cd c:\java\telasoluna-app
build.bat  (Windows) 或 ./build.sh (Linux/Mac)
```

或者手动编译:
```bash
mvn clean install
```

### 第 3 步: 启动应用
```bash
mvn tomcat:run
```

然后在浏览器打开: http://localhost:8080/telasoluna-app/auth/login

## 👤 默认测试账户

| 用户名 | 密码 | 角色 |
|--------|------|------|
| admin | password123 | 管理员 |
| user | password123 | 普通用户 |

## 📁 项目结构速览

```
telasoluna-app/
├── src/main/java/com/example/app/
│   ├── app/controller/
│   │   ├── LoginController.java     ← 登录逻辑
│   │   ├── DashboardController.java ← 仪表板
│   │   └── HomeController.java      ← 首页
│   ├── domain/
│   │   ├── model/User.java          ← 用户模型
│   │   ├── repository/              ← 数据访问层
│   │   └── service/UserService.java ← 业务逻辑
│   ├── config/AppConfig.java        ← 应用配置
│   └── util/PasswordEncoderUtil.java ← 密码工具
├── src/main/webapp/
│   └── WEB-INF/views/
│       ├── auth/login.jsp           ← 登录页面
│       └── dashboard.jsp            ← 用户页面
├── src/main/resources/
│   ├── db/init.sql                  ← 数据库脚本
│   └── spring/applicationContext.xml ← Spring 配置
├── pom.xml                          ← Maven 配置
└── build.bat/build.sh              ← 编译脚本
```

## 🔧 关键文件位置

### 修改数据库连接
文件: `src/main/java/com/example/app/config/AppConfig.java`

```java
dataSource.setUrl("jdbc:mysql://localhost:3306/telasoluna_db");
dataSource.setUsername("root");      // 改这里
dataSource.setPassword("root");      // 改这里
```

### 修改登录逻辑
文件: `src/main/java/com/example/app/app/controller/LoginController.java`

### 修改用户表
文件: `src/main/resources/db/init.sql`

## 🌐 URL 映射

| URL | 说明 |
|-----|------|
| `/auth/login` (GET) | 显示登录页面 |
| `/auth/login` (POST) | 处理登录请求 |
| `/auth/logout` (GET) | 登出 |
| `/dashboard` | 用户仪表板 (需登录) |
| `/` | 首页 |

## 🔐 密码管理

### 如何修改密码？

1. **使用密码工具生成 BCrypt 哈希:**
```bash
java -cp target/telasoluna-app-1.0.0.war com.example.app.util.PasswordEncoderUtil myNewPassword
```

2. **在数据库中更新密码:**
```sql
UPDATE users SET password = '$2a$10$...' WHERE username = 'admin';
```

### 密码加密说明
- 所有密码使用 BCrypt 加密
- 无法逆向解密
- 每次加密结果不同 (salt)

## 📊 数据库信息

```
数据库名: telasoluna_db
表名: users

表结构:
- id (INT, 主键)
- username (VARCHAR, 唯一)
- password (VARCHAR, BCrypt加密)
- email (VARCHAR)
- enabled (BOOLEAN)
- created_date (TIMESTAMP)
- updated_date (TIMESTAMP)
```

## 🛠️ 故障排除

### 问题: 数据库连接失败
**解决方案:**
- [ ] 确认 MySQL Server 在运行
- [ ] 确认数据库 `telasoluna_db` 存在
- [ ] 确认用户名和密码正确
- [ ] 检查防火墙设置

### 问题: Maven 编译失败
**解决方案:**
- [ ] 确认 Java JDK 11+ 已安装
- [ ] 确认 Maven 已安装
- [ ] 运行 `mvn clean install -X` 查看详细错误

### 问题: 登录失败
**解决方案:**
- [ ] 检查用户名是否存在
- [ ] 检查密码是否正确
- [ ] 检查用户是否被禁用 (enabled=true)
- [ ] 查看应用日志获取更多信息

### 问题: 访问被拒绝
**解决方案:**
- [ ] 确认已登录
- [ ] 清除浏览器 Cookie
- [ ] 检查 Session 配置

## 📚 相关文档

- 📖 `README.md` - 详细的项目说明
- 📖 `LOGIN_GUIDE.md` - 登录系统使用指南
- 📖 `DATABASE_SETUP.md` - 数据库设置详细说明
- 📖 `pom.xml` - Maven 依赖配置

## 🔌 技术依赖

- Java 11+
- Spring Framework 5.3.18
- MySQL 5.7+ 或 8.0+
- Tomcat 8.0+ (内嵌在 Maven 插件中)
- Spring Security (密码加密)
- JDBC + JdbcTemplate

## 📝 常用命令

```bash
# 编译
mvn clean install

# 启动应用
mvn tomcat:run

# 清理 Build 目录
mvn clean

# 查看依赖树
mvn dependency:tree

# 跳过测试编译
mvn clean install -DskipTests

# 生成密码哈希
java -cp target/telasoluna-app-1.0.0.war com.example.app.util.PasswordEncoderUtil myPassword
```

## ✨ 项目特点

✅ 完整的登录系统
✅ MySQL 数据库集成
✅ BCrypt 密码加密
✅ Spring MVC 框架
✅ Session 会话管理
✅ 精美的 UI 页面
✅ 错误处理
✅ 日志记录

## 🎯 下一步

可以添加以下功能:

1. **用户注册** - 允许新用户自行注册
2. **权限管理** - 基于角色的访问控制 (RBAC)
3. **忘记密码** - 邮件重置密码
4. **二步认证** - 增强安全性
5. **记住我** - 长期 Cookie 登录
6. **登录历史** - 记录登录日志
7. **API 接口** - RESTful API

## 📞 支持

遇到问题?
1. 检查日志输出
2. 查看相关文档
3. 确认数据库配置

---

**创建时间**: 2025年12月3日
**项目路径**: c:\java\telasoluna-app
**框架**: Telasoluna 5.7.0.RELEASE
