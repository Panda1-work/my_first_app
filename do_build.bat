@echo off
set "JAVA_HOME=C:\Program Files\Microsoft\jdk-17.0.19.10-hotspot"
set "ANDROID_HOME=D:\Android\Sdk"

echo sdk.dir=D:\\Android\\Sdk > "D:\C\Panda_APP\android\local.properties"

echo Syncing Capacitor...
cd /d "D:\C\Panda_APP"
npx cap sync android

echo.
echo Building APK...
cd /d "D:\C\Panda_APP\android"
call gradlew.bat assembleDebug

echo.
if exist "app\build\outputs\apk\debug\app-debug.apk" (
    echo ================================
    echo BUILD SUCCESSFUL!
    echo APK location:
    echo D:\C\Panda_APP\android\app\build\outputs\apk\debug\app-debug.apk
    echo ================================
) else (
    echo BUILD FAILED.
)