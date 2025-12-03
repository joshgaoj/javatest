@echo off
REM Telasoluna Application Startup Script

cd /d %~dp0

echo 正在启动 Telasoluna 应用...
echo.

REM 设置环境变量
set JAVA_HOME=C:\java\OpenJDK11
set M2_HOME=C:\java\Maven
set PATH=%JAVA_HOME%\bin;%M2_HOME%\bin;%PATH%

REM 编译并运行
mvn clean compile

echo.
echo 编译完成！
echo.
echo 项目位置: %cd%
echo Java: %JAVA_HOME%
echo Maven: %M2_HOME%
echo.
pause
