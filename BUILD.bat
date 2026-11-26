@echo off
REM Complete build script for Ad-Free TV Remote app
REM This script downloads all dependencies and builds the APK

echo ============================================
echo TV Remote - Ad-Free Build Script
echo ============================================
echo.

cd /d "%~dp0"

echo Checking for Java...
java -version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Java not found!
    echo Please install Java JDK 17+ from: https://adoptium.net/
    echo Then run this script again.
    pause
    exit /b 1
)

echo.
echo Building Debug APK...
echo.

gradlew.bat assembleDebug

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ============================================
    echo BUILD SUCCESSFUL!
    echo.
    echo APK Location:
    echo   %cd%\app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo The APK is completely AD-FREE!
    echo No ads, no analytics, no tracking.
    echo ============================================

    REM Ask if user wants to install
    set /p INSTALL="Install on connected device? (y/n): "
    if /i "%INSTALL%"=="y" (
        echo Installing APK...
        adb install -r app\build\outputs\apk\debug\app-debug.apk
    )
) else (
    echo.
    echo ============================================
    echo BUILD FAILED!
    echo Check the error messages above.
    echo ============================================
)

pause