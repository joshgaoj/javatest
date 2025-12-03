@echo off
REM Telasoluna 应用启动脚本 - 设置环境变量后启动 Maven

setlocal enabledelayedexpansion

echo.
echo ================================================
echo      Telasoluna 登录系统 - Maven 启动
echo ================================================
echo.

REM 尝试常见的 Java 安装路径
set "JAVA_HOME="
set "MAVEN_HOME="

REM 检查环境变量是否已设置
if defined JAVA_HOME (
    echo 已检测到 JAVA_HOME: %JAVA_HOME%
) else (
    REM 尝试自动找到 Java
    echo 正在查找 Java 安装...
    
    for /d %%d in ("C:\Program Files\Java\jdk*" "C:\Program Files\openjdk*" "C:\Program Files (x86)\Java\jdk*") do (
        if exist "%%d\bin\java.exe" (
            set "JAVA_HOME=%%d"
            echo ✓ 找到 Java: !JAVA_HOME!
            goto java_found
        )
    )
    
    :java_found
    if not defined JAVA_HOME (
        echo ERROR: 无法找到 Java 安装目录
        echo 请确保 Java 已安装在默认位置或设置 JAVA_HOME 环境变量
        pause
        exit /b 1
    )
)

REM 检查 Maven
if defined MAVEN_HOME (
    echo 已检测到 MAVEN_HOME: %MAVEN_HOME%
) else (
    REM 尝试自动找到 Maven
    echo 正在查找 Maven 安装...
    
    for /d %%d in ("C:\Program Files\maven*" "C:\Program Files (x86)\maven*" "C:\apache-maven*") do (
        if exist "%%d\bin\mvn.cmd" (
            set "MAVEN_HOME=%%d"
            echo ✓ 找到 Maven: !MAVEN_HOME!
            goto maven_found
        )
    )
    
    :maven_found
    if not defined MAVEN_HOME (
        echo ERROR: 无法找到 Maven 安装目录
        echo 请确保 Maven 已安装在默认位置或设置 MAVEN_HOME 环境变量
        pause
        exit /b 1
    )
)

REM 设置 PATH
set "PATH=!JAVA_HOME!\bin;!MAVEN_HOME!\bin;%PATH%"

REM 验证安装
echo.
echo 验证 Java 和 Maven...
java -version
echo.
mvn -version
echo.

REM 清理并编译
echo ================================================
echo 正在编译项目...
echo ================================================
echo.
mvn clean install

if %errorlevel% neq 0 (
    echo.
    echo ERROR: 编译失败!
    echo.
    pause
    exit /b 1
)

echo.
echo ================================================
echo 编译成功！正在启动应用...
echo ================================================
echo.

REM 启动 Tomcat
mvn tomcat:run

pause
