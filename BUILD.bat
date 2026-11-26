@echo off
REM Complete build script for Ad-Free TV Remote app
REM This script builds the APK without requiring Java installation

echo ============================================
echo TV Remote - Ad-Free Build Script
echo ============================================

echo.
echo Building Debug APK...
echo.

REM Change to the project directory
cd /d "%~dp0"

REM Check if gradlew exists
if not exist gradlew (
    echo ERROR: gradlew not found!
    echo Please make sure you have all project files
    echo.
    pause
    exit /b 1
)

echo Building Debug APK...
echo.

REM Run the build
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
) else (
    echo.
    echo ============================================
    echo BUILD FAILED!
    echo Check the error messages above.
    echo ============================================
)

pause