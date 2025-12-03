# Telasoluna Login System 使用说明

## 项目概述

这是一个基于 Telasoluna 框架的企业级 Web 应用程序，包含以下功能：
- ✅ 用户登录/登出系统
- ✅ MySQL 数据库集成
- ✅ 密码 BCrypt 加密
- ✅ Session 会话管理
- ✅ 用户信息展示页面

## 项目结构

```
telasoluna-app/
├── src/main/java/com/example/app/
│   ├── app/controller/           # 控制层 (Controllers)
│   │   ├── HomeController.java   # 主页控制器
│   │   ├── LoginController.java  # 登录控制器
│   │   └── DashboardController.java # 仪表板控制器
│   ├── domain/
│   │   ├── model/
│   │   │   └── User.java         # 用户实体类
│   │   ├── repository/
│   │   │   ├── UserRepository.java        # 用户仓储接口
│   │   │   └── UserRepositoryImpl.java    # 用户仓储实现
│   │   └── service/
│   │       └── UserService.java  # 用户业务逻辑
│   └── config/
│       └── AppConfig.java        # 应用配置 (数据源、密码编码器等)
├── src/main/resources/
│   ├── spring/
│   │   └── applicationContext.xml # Spring 配置文件
│   ├── db/
│   │   └── init.sql              # 数据库初始化脚本
│   └── logback.xml               # 日志配置
├── src/main/webapp/
│   └── WEB-INF/
│       ├── web.xml               # Web 应用配置
│       └── views/
│           ├── auth/
│           │   └── login.jsp     # 登录页面
│           └── dashboard.jsp     # 仪表板页面
├── pom.xml                       # Maven 配置
└── DATABASE_SETUP.md             # 数据库设置说明
```

## 快速开始

### 1. 数据库配置

首先，需要创建 MySQL 数据库。执行以下命令：

```bash
mysql -u root -p < src/main/resources/db/init.sql
```

**数据库详情:**
- 数据库名: `telasoluna_db`
- 默认用户: `admin` / `password123`
- 测试用户: `user` / `password123`

### 2. 修改数据库连接信息 (如需要)

编辑 `src/main/java/com/example/app/config/AppConfig.java`:

```java
dataSource.setUrl("jdbc:mysql://localhost:3306/telasoluna_db");
dataSource.setUsername("root");      // 修改为您的用户名
dataSource.setPassword("root");      // 修改为您的密码
```

### 3. 编译项目

```bash
cd c:\java\telasoluna-app
mvn clean install
```

### 4. 启动应用

使用 Tomcat Maven 插件启动：

```bash
mvn tomcat:run
```

或者部署 WAR 文件到 Tomcat Server。

### 5. 访问应用

在浏览器中打开:
```
http://localhost:8080/telasoluna-app/auth/login
```

## 页面说明

### 登录页面 (`/auth/login`)
- 输入用户名和密码
- 密码使用 BCrypt 加密存储
- 登录失败显示错误提示

### 仪表板页面 (`/dashboard`)
- 显示当前登录用户信息
- 需要登录后才能访问
- 未登录时自动跳转到登录页面

### 登出 (`/auth/logout`)
- 清除 Session
- 重定向回登录页面

## 技术栈

- **框架**: Spring Framework 5.3.18
- **Web**: Spring MVC
- **数据库**: MySQL 8.0
- **数据访问**: JDBC + JdbcTemplate
- **密码加密**: Spring Security (BCrypt)
- **日志**: SLF4J + Logback
- **前端**: JSP + JSTL + CSS3

## 核心功能说明

### 用户登录流程

1. 用户访问 `/auth/login` 页面
2. 输入用户名和密码
3. `LoginController` 接收请求
4. `UserService` 验证用户信息:
   - 检查用户是否存在
   - 验证密码 (BCrypt)
5. 登录成功:
   - 用户信息存储在 Session
   - 重定向到 `/dashboard`
6. 登录失败:
   - 显示错误信息
   - 返回登录页面

### 密码加密

所有密码使用 BCrypt 算法加密，安全强度高，无法逆向解密。

### Session 管理

用户登录后，用户信息存储在 Session 中：
```java
session.setAttribute("user", user);
session.setAttribute("userId", user.getId());
session.setAttribute("username", user.getUsername());
```

访问受保护页面时检查 Session 是否存在。

## 常见问题

### Q1: 数据库连接失败？
A: 检查以下几点:
- MySQL Server 是否在运行
- 数据库名称是否为 `telasoluna_db`
- 用户名和密码是否正确
- 防火墙是否阻止了 3306 端口

### Q2: 编译时出现错误？
A: 确保已安装:
- Java JDK 11+
- Maven 3.6+

### Q3: 登录失败？
A: 检查:
- 用户名是否正确
- 密码是否正确 (区分大小写)
- 用户是否被禁用 (enabled = false)

### Q4: 如何修改默认用户密码？
A: 执行以下 SQL:
```sql
UPDATE users SET password = '$2a$10$新的BCrypt密码哈希' WHERE username = 'admin';
```

需要使用 BCrypt 工具生成密码哈希。

## 后续扩展

可以添加以下功能:
- [ ] 用户注册功能
- [ ] 密码重置功能
- [ ] 用户角色和权限管理
- [ ] 记住我 (Remember Me) 功能
- [ ] 登录日志记录
- [ ] 验证码验证
- [ ] 两因素认证 (2FA)
- [ ] OAuth2 社交登录

## 相关文件

- `DATABASE_SETUP.md` - 详细的数据库设置指南
- `pom.xml` - Maven 项目配置
- `src/main/resources/db/init.sql` - 数据库初始化脚本

## 许可证

MIT License

## 支持

如有任何问题，请检查日志文件：
- 应用日志: 控制台输出
- 访问日志: Tomcat 日志目录
