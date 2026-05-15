@echo off
set "JAVA_HOME=C:\Program Files\Microsoft\jdk-21.0.11.10-hotspot"
set "ANDROID_HOME=D:\Android\Sdk"
set "ANDROID_SDK_ROOT=D:\Android\Sdk"

echo Using Java at: "%JAVA_HOME%"
cd /d "D:\C\Panda_APP\android"
echo Running Gradle build...
call gradlew.bat assembleDebug --no-daemon

echo.
if exist "app\build\outputs\apk\debug\app-debug.apk" (
    echo ================================
    echo BUILD SUCCESSFUL!
    echo APK: D:\C\Panda_APP\android\app\build\outputs\apk\debug\app-debug.apk
    echo ================================
) else (
    echo BUILD FAILED - check errors above
)