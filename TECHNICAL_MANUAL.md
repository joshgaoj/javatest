# Telasoluna 登录系统 - 技术配置手册

## 系统架构概览

```
┌─────────────────────────────────────────────────────────┐
│              浏览器 (Browser)                            │
│         HTML / CSS / JavaScript                          │
└────────────────┬────────────────────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────────────────────┐
│           Web 应用层 (Tomcat)                           │
│     Spring MVC DispatcherServlet                         │
└────────┬───────────────────────────────┬────────────────┘
         │                               │
         ▼                               ▼
┌──────────────────┐          ┌──────────────────┐
│  LoginController │          │ DashboardController
│  HomeController  │          │ (需要登录权限)   │
└────────┬─────────┘          └──────────────────┘
         │
         ▼
┌──────────────────────────────────────┐
│    UserService (业务逻辑层)          │
│  - 登录验证                          │
│  - 密码验证 (BCrypt)                │
│  - 用户注册                          │
└─────────┬──────────────────────────┘
          │
          ▼
┌──────────────────────────────────────┐
│  UserRepository (数据访问层)         │
│  - 根据用户名查询                    │
│  - 根据 ID 查询                      │
│  - 保存/更新用户                     │
└─────────┬──────────────────────────┘
          │
          ▼
┌──────────────────────────────────────┐
│  数据库 (MySQL)                       │
│  - users 表                          │
│  - 用户数据持久化                    │
└──────────────────────────────────────┘
```

## 分层架构详解

### 1. 表现层 (Presentation Layer)
**文件位置**: `src/main/webapp/WEB-INF/views/`

负责用户界面和交互:
- `login.jsp` - 登录表单
- `dashboard.jsp` - 用户信息页面

**技术**: JSP + JSTL + CSS3

```
登录页面流程:
1. 用户打开 /auth/login (GET)
2. LoginController 返回 login.jsp
3. 用户填写表单后提交 (POST)
4. 表单提交到 /auth/login
```

### 2. 控制层 (Controller Layer)
**文件位置**: `src/main/java/com/example/app/app/controller/`

处理 HTTP 请求和响应:

#### LoginController
```java
GET  /auth/login   → 显示登录页面
POST /auth/login   → 验证用户信息
GET  /auth/logout  → 清除 Session
```

#### DashboardController
```java
GET  /dashboard    → 显示用户仪表板 (受保护)
```

#### HomeController
```java
GET  /            → 显示首页
```

### 3. 服务层 (Service Layer)
**文件位置**: `src/main/java/com/example/app/domain/service/`

核心业务逻辑:

#### UserService
```java
login(username, password)      // 用户登录
register(username, password)   // 用户注册
getUserById(id)                // 获取用户信息
```

**关键方法 - login 方法流程:**
```
1. 根据用户名从数据库查询用户
2. 检查用户是否存在
3. 检查用户是否被启用
4. 使用 BCrypt 验证密码
5. 如果全部通过，返回用户对象
6. 否则返回 Optional.empty()
```

### 4. 数据访问层 (Repository Layer)
**文件位置**: `src/main/java/com/example/app/domain/repository/`

负责数据库操作:

#### UserRepository (接口)
```java
findByUsername(username)   // 根据用户名查询
findById(id)               // 根据 ID 查询
existsByUsername(username) // 检查用户是否存在
save(user)                 // 保存/更新用户
deleteById(id)             // 删除用户
```

#### UserRepositoryImpl (实现)
使用 JdbcTemplate 执行 SQL:
```java
// 查询示例
String sql = "SELECT * FROM users WHERE username = ?";
User user = jdbcTemplate.queryForObject(sql, new Object[]{username}, 
    (rs, rowNum) -> mapRowToUser(rs));

// 保存示例
String sql = "INSERT INTO users (username, password, ...) VALUES (?, ?, ...)";
jdbcTemplate.update(sql, username, password, ...);
```

### 5. 模型层 (Model Layer)
**文件位置**: `src/main/java/com/example/app/domain/model/`

#### User 类
```java
public class User {
    private Integer id;           // 用户 ID
    private String username;      // 用户名
    private String password;      // 加密后的密码
    private String email;         // 邮箱
    private Boolean enabled;      // 是否启用
    private Date createdDate;     // 创建时间
    private Date updatedDate;     // 更新时间
}
```

### 6. 配置层 (Configuration Layer)
**文件位置**: `src/main/java/com/example/app/config/`

#### AppConfig 类

**数据源配置 (DataSource)**
```java
@Bean
public DataSource dataSource() {
    DriverManagerDataSource dataSource = new DriverManagerDataSource();
    dataSource.setDriverClassName("com.mysql.cj.jdbc.Driver");
    dataSource.setUrl("jdbc:mysql://localhost:3306/telasoluna_db");
    dataSource.setUsername("root");
    dataSource.setPassword("root");
    return dataSource;
}
```

**JdbcTemplate 配置**
```java
@Bean
public JdbcTemplate jdbcTemplate(DataSource dataSource) {
    return new JdbcTemplate(dataSource);
}
```

**密码编码器配置 (PasswordEncoder)**
```java
@Bean
public PasswordEncoder passwordEncoder() {
    return new BCryptPasswordEncoder(); // 使用 BCrypt
}
```

---

## 核心流程详解

### 登录流程

```
用户点击登录
    │
    ▼
HTTP POST /auth/login
    │ (username=admin, password=password123)
    ▼
LoginController.login()
    │
    ├─ 获取用户名和密码
    │
    ▼
UserService.login()
    │
    ├─ userRepository.findByUsername(username)
    │
    ├─ 检查用户是否存在
    │
    ├─ 检查 user.getEnabled() == true
    │
    ├─ passwordEncoder.matches(rawPassword, encodedPassword)
    │
    ▼
    ├─ 密码正确?
    │  ├─ YES → 返回 Optional<User>
    │  └─ NO  → 返回 Optional.empty()
    │
    ▼
LoginController 处理结果
    │
    ├─ 成功 (Optional.isPresent())
    │  ├─ session.setAttribute("user", user)
    │  ├─ session.setAttribute("userId", user.getId())
    │  ├─ session.setAttribute("username", user.getUsername())
    │  └─ redirect:/dashboard
    │
    └─ 失败 (Optional.isEmpty())
       ├─ mav.addObject("error", "Invalid username or password")
       └─ return login.jsp
```

### 访问受保护页面流程

```
用户访问 /dashboard
    │
    ▼
DashboardController.dashboard()
    │
    ├─ 从 Session 获取 user 对象
    │
    ▼
    ├─ user == null?
    │  ├─ YES → redirect:/auth/login
    │  └─ NO  → 显示 dashboard.jsp
```

### 登出流程

```
用户点击登出链接
    │
    ▼
HTTP GET /auth/logout
    │
    ▼
LoginController.logout()
    │
    ├─ session.invalidate() // 清除所有 Session 属性
    │
    ▼
redirect:/auth/login
    │
    ▼
显示登录页面 (附带登出消息)
```

---

## 数据库设计

### Users 表详解

```sql
CREATE TABLE users (
    -- 主键和自增
    id INT PRIMARY KEY AUTO_INCREMENT,
    
    -- 用户名 (唯一约束)
    username VARCHAR(50) NOT NULL UNIQUE,
    
    -- 密码 (BCrypt 加密, 需要更长的字段存储哈希值)
    password VARCHAR(255) NOT NULL,
    
    -- 电子邮箱
    email VARCHAR(100) NOT NULL,
    
    -- 账户启用状态 (default: TRUE)
    enabled BOOLEAN DEFAULT TRUE,
    
    -- 创建时间戳 (自动设置为当前时间)
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- 更新时间戳 (更新时自动更新)
    updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    -- 索引提高查询性能
    INDEX idx_username (username)
);
```

### 字段说明

| 字段 | 类型 | 长度 | 约束 | 说明 |
|------|------|------|------|------|
| id | INT | - | PK, AUTO_INCREMENT | 主键 |
| username | VARCHAR | 50 | NOT NULL, UNIQUE | 用户名 (唯一) |
| password | VARCHAR | 255 | NOT NULL | BCrypt 密码哈希 |
| email | VARCHAR | 100 | NOT NULL | 邮箱地址 |
| enabled | BOOLEAN | - | DEFAULT TRUE | 账户是否启用 |
| created_date | TIMESTAMP | - | DEFAULT CURRENT_TIMESTAMP | 创建时间 |
| updated_date | TIMESTAMP | - | ON UPDATE CURRENT_TIMESTAMP | 更新时间 |

### 为什么密码字段长度是 255?

BCrypt 生成的哈希值长度为 60 字符，但使用 VARCHAR(255) 可以:
- 兼容其他加密算法
- 留有升级空间
- 避免数据截断

### 示例数据

```sql
-- admin 用户 (password123 的 BCrypt 哈希)
INSERT INTO users (username, password, email, enabled) 
VALUES ('admin', '$2a$10$slYQmyNdGzin7olVN3p0HeJJzXcvPvMJGf3CYCLc3k1J8l5x0jK42', 'admin@example.com', TRUE);

-- user 用户 (password123 的 BCrypt 哈希)
INSERT INTO users (username, password, email, enabled) 
VALUES ('user', '$2a$10$5TQK2Y.QbhZn3HqXp/qJteI9C0H5XqKFy8L0P5/F/yYj8YZ8WCy3m', 'user@example.com', TRUE);
```

---

## 密码加密详解

### BCrypt 算法说明

BCrypt 是一种针对密码的自适应安全哈希算法，特点:

1. **单向加密** - 无法逆向解密
2. **自动加盐** - 每次加密结果都不同
3. **可配置强度** - 通过 strength 参数控制
4. **安全防护** - 抵抗彩虹表攻击

### BCrypt 密码加密过程

```
原始密码: "password123"
    │
    ▼
BCryptPasswordEncoder.encode()
    │
    ├─ 生成随机盐 (salt)
    ├─ 使用盐对密码进行哈希
    ├─ 进行 16 轮迭代加密 (strength=10)
    │
    ▼
加密后的密码: "$2a$10$slYQmyNdGzin7olVN3p0HeJJzXcvPvMJGf3CYCLc3k1J8l5x0jK42"
    │
    ▼
存储到数据库
```

### BCrypt 哈希结构

```
$2a$10$slYQmyNdGzin7olVN3p0HeJJzXcvPvMJGf3CYCLc3k1J8l5x0jK42
│ │ │ │                    │
│ │ │ └─ Strength/Cost (2^10 = 1024 轮)
│ │ └──── Salt (22 字符)
│ └────── Version (2a)
└──────── Prefix
```

### 密码验证过程

```
用户输入: "password123"
    │
    ▼
数据库中的哈希: "$2a$10$slYQmyNdGzin7olVN3p0HeJJzXcvPvMJGf3CYCLc3k1J8l5x0jK42"
    │
    ▼
BCryptPasswordEncoder.matches(rawPassword, encodedPassword)
    │
    ├─ 使用相同的算法对用户输入进行加密
    ├─ 但使用数据库中的盐
    │
    ▼
比较两个哈希值
    │
    ├─ 相同 → 密码正确 ✓
    └─ 不同 → 密码错误 ✗
```

---

## Spring MVC 工作流程

```
┌────────────────────────────────────────────┐
│  1. HTTP 请求抵达 Tomcat                   │
│     GET /auth/login                       │
└───────────────┬────────────────────────────┘
                │
┌───────────────▼────────────────────────────┐
│  2. DispatcherServlet 拦截请求            │
│     (配置在 web.xml)                       │
└───────────────┬────────────────────────────┘
                │
┌───────────────▼────────────────────────────┐
│  3. 映射到对应 Controller                  │
│     /auth/login → LoginController.loginPage()
└───────────────┬────────────────────────────┘
                │
┌───────────────▼────────────────────────────┐
│  4. 执行 Controller 方法                   │
│     return new ModelAndView("auth/login")  │
└───────────────┬────────────────────────────┘
                │
┌───────────────▼────────────────────────────┐
│  5. ViewResolver 解析视图                  │
│     "auth/login" → /WEB-INF/views/auth/login.jsp
└───────────────┬────────────────────────────┘
                │
┌───────────────▼────────────────────────────┐
│  6. 渲染 JSP 页面                          │
│     生成 HTML 响应                         │
└───────────────┬────────────────────────────┘
                │
┌───────────────▼────────────────────────────┐
│  7. 返回 HTTP 响应给浏览器                 │
│     状态码: 200 OK                        │
└────────────────────────────────────────────┘
```

---

## 依赖注入 (Dependency Injection)

本项目使用 Spring 的依赖注入:

```java
// LoginController.java
@Controller
public class LoginController {
    
    @Autowired  // 自动注入 UserService
    private UserService userService;
    
    // userService 由 Spring 容器创建和管理
    // 不需要手动 new UserService()
}

// UserService.java
@Service
public class UserService {
    
    @Autowired  // 自动注入 UserRepository
    private UserRepository userRepository;
}

// UserRepositoryImpl.java
@Repository
public class UserRepositoryImpl implements UserRepository {
    
    @Autowired  // 自动注入 JdbcTemplate
    private JdbcTemplate jdbcTemplate;
}
```

**优点:**
- 松耦合
- 易于测试
- 代码灵活性高
- 自动生命周期管理

---

## 事务和并发考虑

### 当前实现

项目使用基本的 JDBC 操作，未添加事务控制。

### 添加事务支持

如需添加事务控制:

```java
@Service
public class UserService {
    
    @Transactional  // Spring 自动管理事务
    public User register(String username, String password, String email) {
        // 多个数据库操作
        // 如果任意一个失败，所有操作都会回滚
        userRepository.save(user);
    }
}
```

### 并发考虑

当前实现中:
- Session 是线程安全的
- JdbcTemplate 是线程安全的
- 数据库连接池自动管理连接

---

## 常见配置修改

### 修改端口

在 `pom.xml` 的 `tomcat-maven-plugin` 中:

```xml
<plugin>
    <groupId>org.apache.tomcat.maven</groupId>
    <artifactId>tomcat-maven-plugin</artifactId>
    <configuration>
        <port>9090</port>  <!-- 改为其他端口 -->
    </configuration>
</plugin>
```

### 修改上下文路径

在 `pom.xml` 中:

```xml
<configuration>
    <path>/myapp</path>  <!-- 改为 /myapp -->
</configuration>
```

然后访问: `http://localhost:8080/myapp/auth/login`

### 修改字符集

在 `web.xml` 中已配置:

```xml
<init-param>
    <param-name>encoding</param-name>
    <param-value>UTF-8</param-value>
</init-param>
```

---

## 调试技巧

### 1. 添加日志

```java
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Service
public class UserService {
    
    private static final Logger logger = LoggerFactory.getLogger(UserService.class);
    
    public Optional<User> login(String username, String password) {
        logger.info("User login attempt: {}", username);
        // ...
        logger.error("Login failed for user: {}", username);
    }
}
```

### 2. 在 logback.xml 中调整日志级别

```xml
<root level="DEBUG">  <!-- 改为 DEBUG 以查看更多日志 -->
    <appender-ref ref="STDOUT" />
</root>
```

### 3. 使用 IDE 调试器

在 IDE (如 IntelliJ IDEA) 中:
- 设置断点
- 启动调试模式 (Debug)
- 逐步执行

---

## 性能优化建议

1. **数据库索引**
   ```sql
   CREATE INDEX idx_username ON users(username);
   ```

2. **连接池**
   - 考虑添加 HikariCP 或 Druid

3. **缓存**
   - 使用 Redis 缓存用户信息

4. **查询优化**
   - 避免 N+1 查询
   - 使用 SELECT 列而非 SELECT *

5. **会话管理**
   - 考虑使用分布式会话 (如 Redis)

---

## 本文档版本

- **创建日期**: 2025年12月3日
- **项目版本**: 1.0.0
- **Java 版本**: 11+
- **框架版本**: Telasoluna 5.7.0.RELEASE

---

如有任何技术问题，请参考相关源代码注释或查阅 Spring Framework 官方文档。
