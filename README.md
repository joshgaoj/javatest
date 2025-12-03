# Telasoluna Enterprise Web Application

这是一个基于 Telasoluna Framework 的企业级 Web 应用项目。

## 环境配置

### 已安装的工具
- **Java JDK**: OpenJDK 11.0.21
  - 位置: `C:\java\OpenJDK11`
  - JAVA_HOME: `C:\java\OpenJDK11`

- **Maven**: 3.8.6
  - 位置: `C:\java\Maven`
  - M2_HOME: `C:\java\Maven`

### 验证安装

```bash
java -version
mvn -version
```

## 项目结构

```
telasoluna-app/
├── pom.xml                          # Maven 配置文件
├── src/
│   ├── main/
│   │   ├── java/com/example/app/
│   │   │   └── HomeController.java  # 示例 Spring MVC 控制器
│   │   ├── resources/
│   │   │   ├── spring/
│   │   │   │   └── applicationContext.xml    # Spring 配置
│   │   │   └── logback.xml          # Logback 日志配置
│   │   └── webapp/WEB-INF/
│   │       ├── web.xml              # Servlet 配置
│   │       └── views/
│   │           └── home.jsp         # 首页视图
│   └── test/java/com/example/app/   # 测试目录
└── build.bat                        # Windows 编译脚本
```

## 主要依赖

- **Terasoluna GFW**: 5.7.0.RELEASE
- **Spring Framework**: 5.3.18
- **Logback**: 1.2.11
- **SLF4J**: 1.7.36
- **JUnit**: 4.13.2

## 常用命令

### 编译项目
```bash
cd C:\java\telasoluna-app
mvn clean compile
```

### 打包为 WAR
```bash
mvn clean package
```

### 运行测试
```bash
mvn test
```

### 清除构建文件
```bash
mvn clean
```

### 显示项目信息
```bash
mvn info
```

## 项目文件说明

### pom.xml
Maven 项目配置文件，定义了项目的依赖关系和构建配置。

### applicationContext.xml
Spring 框架配置文件，定义了：
- 组件扫描（Component Scanning）
- 注解驱动的 MVC（Annotation-driven MVC）
- 视图解析器（View Resolver）

### web.xml
Web 应用配置文件，定义了：
- DispatcherServlet 映射
- 字符编码过滤器

### logback.xml
日志配置文件，定义了：
- 控制台输出（ConsoleAppender）
- 日志格式
- 日志级别

### HomeController.java
示例 Spring MVC 控制器，处理根路径请求。

### home.jsp
首页视图，显示欢迎信息。

## 后续步骤

1. **开发应用逻辑**
   - 在 `src/main/java/com/example/app` 目录下添加更多的 Java 类
   - 创建 Service、Repository、Dto 等类

2. **添加数据库支持**
   - 修改 `pom.xml` 添加数据库驱动依赖（如 MySQL、PostgreSQL）
   - 配置数据源在 `applicationContext.xml`

3. **添加更多视图**
   - 在 `src/main/webapp/WEB-INF/views` 目录下添加更多 JSP 文件

4. **部署应用**
   - 生成 WAR 文件：`mvn package`
   - 将 WAR 部署到 Tomcat、Jetty 等应用服务器

## 技术栈

| 技术 | 版本 |
|------|------|
| Java | 11 |
| Spring Framework | 5.3.18 |
| Terasoluna GFW | 5.7.0.RELEASE |
| Maven | 3.8.6 |
| Logback | 1.2.11 |

## 参考资源

- [Terasoluna 官方文档](https://terasoluna.org)
- [Spring Framework 文档](https://spring.io/projects/spring-framework)
- [Maven 中央仓库](https://repo.maven.apache.org/maven2/)

## 注意事项

- 确保 Java 和 Maven 的环境变量已正确配置
- 所有源代码使用 UTF-8 编码
- 项目默认使用 SLF4J + Logback 作为日志框架
- WAR 打包配置已在 `pom.xml` 中定义

## 许可证

MIT License
