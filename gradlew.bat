@echo off
setlocal
set DIRNAME=%~dp0
set LIBDIR=%DIRNAME%gradle\wrapper
set CLASSPATH=%LIBDIR%\gradle-wrapper.jar
if not exist "%CLASSPATH%" (
  echo ERROR: Could not find gradle wrapper jar at %CLASSPATH%
  exit /b 1
)
set JAVA_CMD=java
"%JAVA_CMD%" -classpath "%CLASSPATH%" org.gradle.wrapper.GradleWrapperMain %*
