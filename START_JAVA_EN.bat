@echo off
REM Telasoluna Application Startup Script - Set environment variables and run Maven

setlocal enabledelayedexpansion

echo.
echo ================================================
echo      Telasoluna Login System - Maven Startup
echo ================================================
echo.

REM Check if JAVA_HOME is already set
if defined JAVA_HOME (
    echo Detected JAVA_HOME: %JAVA_HOME%
    goto skip_java_search
)

REM Try to auto-find Java
echo Searching for Java installation...

if exist "C:\Program Files\Java\jdk11\bin\java.exe" (
    set "JAVA_HOME=C:\Program Files\Java\jdk11"
    echo Found Java: !JAVA_HOME!
    goto skip_java_search
)

if exist "C:\Program Files\openjdk\bin\java.exe" (
    set "JAVA_HOME=C:\Program Files\openjdk"
    echo Found Java: !JAVA_HOME!
    goto skip_java_search
)

echo ERROR: Could not find Java installation directory
pause
exit /b 1

:skip_java_search

REM Check if MAVEN_HOME is already set
if defined MAVEN_HOME (
    echo Detected MAVEN_HOME: %MAVEN_HOME%
    goto skip_maven_search
)

REM Try to auto-find Maven
echo Searching for Maven installation...

if exist "C:\java\Maven\bin\mvn.cmd" (
    set "MAVEN_HOME=C:\java\Maven"
    echo Found Maven: !MAVEN_HOME!
    goto skip_maven_search
)

if exist "C:\Program Files\maven\bin\mvn.cmd" (
    set "MAVEN_HOME=C:\Program Files\maven"
    echo Found Maven: !MAVEN_HOME!
    goto skip_maven_search
)

if exist "C:\apache-maven\bin\mvn.cmd" (
    set "MAVEN_HOME=C:\apache-maven"
    echo Found Maven: !MAVEN_HOME!
    goto skip_maven_search
)

echo ERROR: Could not find Maven installation directory
pause
exit /b 1

:skip_maven_search

REM Set PATH
set "PATH=!JAVA_HOME!\bin;!MAVEN_HOME!\bin;%PATH%"

REM Verify installations
echo.
echo Verifying Java and Maven installations...
java -version
echo.
mvn -version
echo.

REM Clean and compile
echo ================================================
echo Compiling project...
echo ================================================
echo.
mvn clean install

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Compilation failed!
    echo.
    pause
    exit /b 1
)

echo.
echo ================================================
echo Compilation successful! Starting application...
echo ================================================
echo.

REM Start Tomcat
mvn tomcat:run

pause
