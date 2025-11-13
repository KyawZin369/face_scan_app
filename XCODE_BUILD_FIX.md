# Fix Xcode Build Error - Module 'camera_avfoundation' not found

## ✅ Quick Fix Steps

### Step 1: Close Xcode Completely
- Quit Xcode entirely (Cmd+Q)
- Don't just close the window

### Step 2: Clean Xcode Derived Data
Run this command in Terminal:
```bash
rm -rf ~/Library/Developer/Xcode/DerivedData/*
```

Or run the fix script:
```bash
./fix_xcode_build.sh
```

### Step 3: Open the CORRECT File
**CRITICAL**: You MUST open the **workspace** file, NOT the project file!

✅ **CORRECT**: `ios/Runner.xcworkspace`  
❌ **WRONG**: `ios/Runner.xcodeproj`

To open:
```bash
open ios/Runner.xcworkspace
```

Or in Finder:
- Navigate to `ios/` folder
- Double-click `Runner.xcworkspace` (the blue icon, NOT the yellow folder)

### Step 4: Clean Build Folder in Xcode
1. In Xcode menu: **Product** → **Clean Build Folder** (or press Shift+Cmd+K)
2. Wait for it to complete

### Step 5: Build Again
1. Press **Cmd+B** to build
2. Or go to **Product** → **Build**

## 🔍 Verify You're Using the Workspace

In Xcode, check the window title:
- ✅ Should say: "Runner.xcworkspace"
- ❌ Should NOT say: "Runner.xcodeproj"

If you see `.xcodeproj`, you opened the wrong file! Close it and open the workspace.

## 🛠️ If Still Not Working

1. **Check Build Settings**:
   - Select **Runner** project in left sidebar
   - Select **Runner** target
   - Go to **Build Settings** tab
   - Search for "Framework Search Paths"
   - Should include: `$(inherited)` and Pods paths

2. **Verify Pods are Linked**:
   - In Xcode, expand **Pods** in the left sidebar
   - You should see `camera_avfoundation` listed

3. **Reinstall Pods**:
   ```bash
   cd ios
   pod deintegrate
   pod install
   ```

4. **Check for Multiple Xcode Versions**:
   - Make sure you're using the same Xcode version that Flutter expects
   - Run: `flutter doctor -v` to check

## 📝 Common Mistakes

1. ❌ Opening `.xcodeproj` instead of `.xcworkspace`
2. ❌ Not cleaning build folder after pod install
3. ❌ Building before pods are fully installed
4. ❌ Using old Xcode cache (DerivedData)

## ✅ Success Indicators

When it's working correctly:
- Xcode shows "Runner.xcworkspace" in the title
- Pods folder is visible in Xcode's left sidebar
- Build completes without module errors
- All frameworks are found


