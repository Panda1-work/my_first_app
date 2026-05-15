@echo off
set "JAVA_HOME=C:\Program Files\Microsoft\jdk-17.0.19.10-hotspot"
set "ANDROID_HOME=D:\Android\Sdk"

echo Setting up local.properties...
echo sdk.dir=D:\\Android\\Sdk > "D:\C\Panda_APP\android\local.properties"

echo.
echo Checking SDK command line tools...
if exist "%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat" (
    echo sdkmanager found!
) else (
    echo sdkmanager not found, extracting...
    mkdir "%ANDROID_HOME%\cmdline-tools" 2>nul
    powershell -Command "Expand-Archive -LiteralPath 'D:\C\Panda_APP\cmdline-tools.zip\commandlinetools-win-11076708_latest.zip' -DestinationPath '%ANDROID_HOME%\cmdline-tools\latest'"
)

echo.
echo Checking if extraction succeeded...
if exist "%ANDROID_HOME%\cmdline-tools\latest\cmdline-tools\bin\sdkmanager.bat" (
    echo Found nested structure, moving files...
    mkdir "%ANDROID_HOME%\cmdline-tools\latest_temp" 2>nul
    xcopy /E /Y /Q "%ANDROID_HOME%\cmdline-tools\latest\cmdline-tools\*" "%ANDROID_HOME%\cmdline-tools\latest_temp\" >nul
    rmdir /S /Q "%ANDROID_HOME%\cmdline-tools\latest"
    rename "%ANDROID_HOME%\cmdline-tools\latest_temp" "latest"
)

echo.
echo Accepting SDK licenses...
echo y| "%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat" --sdk_root="%ANDROID_HOME%" --licenses
echo y| "%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat" --sdk_root="%ANDROID_HOME%" --licenses
echo y| "%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat" --sdk_root="%ANDROID_HOME%" --licenses
echo y| "%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat" --sdk_root="%ANDROID_HOME%" --licenses

echo.
echo Downloading Android SDK components...
"%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat" --sdk_root="%ANDROID_HOME%" "platform-tools" "platforms;android-34" "build-tools;34.0.0"

echo.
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
    echo APK: D:\C\Panda_APP\android\app\build\outputs\apk\debug\app-debug.apk
    echo ================================
) else (
    echo BUILD FAILED. Please check the errors above.
)
pause