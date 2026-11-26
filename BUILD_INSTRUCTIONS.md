# How to Build the Ad-Free TV Remote App APK

## Option 1: Using Android Studio (Recommended)

### Step 1: Install Android Studio
1. Download Android Studio from: https://developer.android.com/studio
2. Install it (default settings recommended)

### Step 2: Open the Project
1. Open Android Studio
2. Click "Open an existing Android Studio Project"
3. Navigate to: `D:/mobile apps/ad-free-tv-remote`
4. Click "OK"

### Step 3: Sync Gradle
1. Android Studio will automatically sync Gradle
2. Wait for dependencies to download (may take 1-2 minutes)

### Step 4: Build the APK
1. Menu: **Build** → **Build Bundle(s) / APK(s)** → **Build APK**
2. OR use shortcut: `Ctrl+F9` (Build > Build APK)

### Step 5: Find Your APK
- Location: `D:/mobile apps/ad-free-tv-remote/app/build/outputs/apk/debug/app-debug.apk`
- Size: ~10-15 MB
- Install: Double-click the APK file or use `adb install app-debug.apk`

---

## Option 2: Using Command Line (if Android SDK is installed)

1. Open Command Prompt
2. Navigate to project:
   ```cmd
   cd "D:/mobile apps\ad-free-tv-remote"
   ```
3. Build APK:
   ```cmd
   gradlew.bat assembleDebug
   ```
4. Find APK at:
   `app\build\outputs\apk\debug\app-debug.apk`

---

## What's Included (Ad-Free)

✅ No advertising SDKs  
✅ No analytics/tracking  
✅ No Firebase  
✅ No third-party libraries  
✅ Simple TV remote interface  

## Features
- 3x10 button grid layout
- Power, Volume, Channel controls
- Number pad (1-9, 0)
- Navigation buttons (UP, DOWN, LEFT, RIGHT, SELECT)
- Input, Mute, Menu, Guide, Exit, Back, Info buttons

## Minimum Requirements
- Android SDK 34
- Java JDK 17+ (bundled with Android Studio)
- Android device/emulator with Bluetooth support