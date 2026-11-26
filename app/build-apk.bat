@echo off
REM Build script for ad-free-tv-remote APK
REM Requires: Android Studio/Command line tools installed

echo ============================================
echo TV Remote - Ad-Free APK Build Script
echo ============================================
echo.

REM Check if gradlew exists
if not exist "gradlew.bat" (
    echo ERROR: gradlew.bat not found!
    echo Please run this script from the Android Studio project root.
    echo Or open Android Studio and build from there.
    pause
    exit /b 1
)

echo Building debug APK...
echo.

cls
gradlew.bat assembleDebug

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ============================================
    echo BUILD SUCCESSFUL!
    echo APK Location:
    echo   app\build\outputs\apk\debug\app-debug.apk
    echo ============================================
) else (
    echo.
    echo ============================================
    echo BUILD FAILED!
    echo Check the error messages above.
    echo ============================================
)

pause