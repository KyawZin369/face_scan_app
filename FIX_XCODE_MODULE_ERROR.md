# Fix "Module 'camera_avfoundation' not found" in Xcode

## ✅ The Real Solution

The issue is that `@import camera_avfoundation;` fails when building directly in Xcode because the module isn't available at compile time. I've updated the import to use the umbrella header directly.

## 🔧 Steps to Fix in Xcode

### Step 1: Clean Everything
```bash
# In Terminal
cd "/Volumes/Transcend/Testing Employee Face Scan project/employee_face_scan_project"
rm -rf ~/Library/Developer/Xcode/DerivedData/*
```

In Xcode:
- **Product** → **Clean Build Folder** (Shift+Cmd+K)

### Step 2: Build Pods First (CRITICAL)

This is the key step that fixes the issue:

1. In Xcode, look at the **scheme dropdown** (top left, next to the play button)
2. Click it and select **"Pods-Runner"**
3. **Product** → **Build** (Cmd+B)
4. Wait for it to complete successfully
5. Switch back to **"Runner"** scheme
6. **Product** → **Build** (Cmd+B)

### Step 3: Verify Build Order

Make sure Pods are built before Runner:

1. **Edit Scheme** (click scheme dropdown → Edit Scheme...)
2. Go to **Build** tab
3. Make sure **Pods-Runner** is listed **above** **Runner**
4. If not, drag **Pods-Runner** above **Runner**
5. Click **Close**

### Step 4: Check Build Settings

1. Select **Runner** project → **Runner** target
2. **Build Settings** tab
3. Search for **"Framework Search Paths"**
4. Make sure it includes `$(inherited)` at the top
5. Search for **"Enable Modules (C and Objective-C)"** → Should be **YES**

## 🎯 Why This Happens

When you build directly in Xcode:
- Xcode tries to compile `GeneratedPluginRegistrant.m` before Pods are built
- The `@import camera_avfoundation;` statement fails because the module doesn't exist yet
- Flutter build works because it builds Pods first automatically

## ✅ Solution Applied

I've updated `GeneratedPluginRegistrant.m` to:
1. First try the header import (works if Pods are built)
2. Fall back to umbrella header (more reliable)
3. Only use `@import` as last resort

## 🚀 Quick Fix

**The fastest solution:**
1. Build **Pods-Runner** scheme first
2. Then build **Runner** scheme

This ensures all frameworks are available before Runner tries to import them.

## 📱 For Device Build

When building for your iPhone:
1. Make sure **Pods-Runner** builds successfully first
2. Then build **Runner** for your device
3. The module error should be resolved

## 🔄 Alternative: Use Flutter Build

If Xcode still has issues:
```bash
flutter build ios --debug
```
Then in Xcode, just click **Run** - it will use the Flutter-built app.


