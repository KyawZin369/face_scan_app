# Build on iPhone from Xcode - Step by Step Guide

## ✅ Setup Code Signing for Device

### Step 1: Sign in to Your Apple ID in Xcode

1. Open Xcode
2. Go to **Xcode** → **Settings** (or **Preferences**)
3. Click **Accounts** tab
4. Click **+** button (bottom left)
5. Select **Apple ID**
6. Enter your Apple ID and password
7. Click **Sign In**

### Step 2: Configure Signing & Capabilities

1. In Xcode, select **Runner** project (blue icon) in left sidebar
2. Select **Runner** target
3. Go to **Signing & Capabilities** tab
4. Check **"Automatically manage signing"**
5. Select your **Team** from the dropdown (your Apple ID)
6. Xcode will automatically:
   - Create/select a provisioning profile
   - Set up code signing
   - Configure bundle identifier

### Step 3: Select Your iPhone

1. At the top of Xcode, next to the scheme selector
2. Click the device dropdown (should show "Any iOS Device" or simulator)
3. Select your connected iPhone from the list
4. Your iPhone should appear as: **"Your iPhone Name (iOS version)"**

### Step 4: Build and Run

1. Make sure your iPhone is:
   - Connected via USB cable
   - Unlocked
   - Trusted (if first time, tap "Trust" on iPhone when prompted)

2. In Xcode:
   - Click the **Play** button (▶️) or press **Cmd+R**
   - Or go to **Product** → **Run**

### Step 5: Trust Developer on iPhone (First Time Only)

If this is the first time installing on your device:

1. On your iPhone, go to **Settings** → **General** → **VPN & Device Management**
2. Tap on your developer account (your email)
3. Tap **Trust "[Your Name]"**
4. Tap **Trust** to confirm

## 🔧 Troubleshooting

### Error: "No signing certificate found"

**Fix:**
1. In Xcode → **Signing & Capabilities**
2. Make sure **Team** is selected
3. If no team appears, go to **Xcode** → **Settings** → **Accounts** and add your Apple ID

### Error: "Provisioning profile doesn't match"

**Fix:**
1. In **Signing & Capabilities**, uncheck and recheck **"Automatically manage signing"**
2. Xcode will regenerate the provisioning profile

### Error: "Device not found" or iPhone doesn't appear

**Fix:**
1. Unplug and replug USB cable
2. On iPhone: **Settings** → **General** → **About** → Check if device is recognized
3. In Xcode: **Window** → **Devices and Simulators** → Check if device appears
4. Try a different USB cable or port

### Error: "Could not launch [app name]"

**Fix:**
1. On iPhone: **Settings** → **General** → **VPN & Device Management**
2. Trust your developer certificate
3. Try building again

### Error: "Module 'camera_avfoundation' not found" when building for device

**Fix:**
1. Make sure you're building the **Runner** scheme (not Pods)
2. **Product** → **Clean Build Folder** (Shift+Cmd+K)
3. Build **Pods-Runner** scheme first, then **Runner**
4. Or use Flutter build: `flutter build ios --debug` then run from Xcode

## 📱 Alternative: Build with Flutter, Run from Xcode

If Xcode build still has issues:

1. **Build with Flutter:**
   ```bash
   flutter build ios --debug
   ```

2. **Then in Xcode:**
   - Make sure your iPhone is selected as the target device
   - Click **Run** (▶️) - it will use the Flutter-built app

## ✅ Quick Checklist

- [ ] Apple ID signed in to Xcode
- [ ] Team selected in Signing & Capabilities
- [ ] "Automatically manage signing" is checked
- [ ] iPhone connected and unlocked
- [ ] iPhone selected as target device in Xcode
- [ ] Developer certificate trusted on iPhone (first time)

## 🎯 Most Common Issue

**"No signing certificate"** - This means:
1. You haven't signed in to Xcode with your Apple ID, OR
2. You haven't selected a Team in Signing & Capabilities

Fix: Follow Steps 1 and 2 above.

