# Telasoluna Login System - Database Setup Guide

## 数据库配置说明

本项目使用 MySQL 数据库，以下是设置步骤：

### 前置条件
- MySQL Server 已安装 (版本 5.7+ 或 8.0+)
- MySQL 用户具有创建数据库的权限

### 数据库初始化步骤

#### 方法 1: 使用 MySQL 命令行

1. 打开 MySQL Command Line Client:
   ```bash
   mysql -u root -p
   ```

2. 执行初始化脚本:
   ```bash
   source src/main/resources/db/init.sql
   ```

#### 方法 2: 使用 MySQL Workbench
1. 打开 MySQL Workbench
2. 创建新的连接到您的 MySQL Server
3. 打开 File > Open SQL Script
4. 选择 `src/main/resources/db/init.sql`
5. 执行脚本

#### 方法 3: 使用命令行工具
```bash
mysql -u root -p < src/main/resources/db/init.sql
```

### 数据库信息

- **数据库名**: telasoluna_db
- **字符集**: utf8mb4 (支持中文)
- **表**: users

### Users 表结构

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT | 用户ID (主键，自增) |
| username | VARCHAR(50) | 用户名 (唯一) |
| password | VARCHAR(255) | 密码 (BCrypt加密) |
| email | VARCHAR(100) | 邮箱 |
| enabled | BOOLEAN | 是否启用 |
| created_date | TIMESTAMP | 创建时间 |
| updated_date | TIMESTAMP | 更新时间 |

### 默认测试用户

| 用户名 | 密码 | 邮箱 |
|--------|------|------|
| admin | password123 | admin@example.com |
| user | password123 | user@example.com |

### 配置数据库连接

修改 `src/main/java/com/example/app/config/AppConfig.java`:

```java
dataSource.setUrl("jdbc:mysql://localhost:3306/telasoluna_db");
dataSource.setUsername("root");
dataSource.setPassword("your_password");
```

### MySQL 驱动版本

项目使用 MySQL Connector/J 8.0.33，兼容 MySQL 5.7+ 和 8.0+

如有任何问题，请检查：
1. MySQL 服务是否运行
2. 数据库连接配置是否正确
3. 用户名和密码是否正确
