@echo off
set "JAVA_HOME=C:\Program Files\Microsoft\jdk-17.0.19.10-hotspot"
cd /d "%~dp0"
call gradlew.bat assembleDebug
echo.
echo Build complete! APK location:
echo %~dp0app\build\outputs\apk\debug\app-debug.apk
pause