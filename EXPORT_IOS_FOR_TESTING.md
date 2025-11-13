# Export iOS App for Testing - Step by Step Guide

## Prerequisites
- Xcode installed (you have Xcode 26.1)
- Apple Developer Account (free account works for testing)
- iOS device connected (optional, for direct installation)

## Method 1: Export via Xcode (Recommended for Testing)

### Step 1: Open the Project in Xcode
1. Navigate to the project folder
2. Open `ios/Runner.xcworkspace` (NOT .xcodeproj) in Xcode
   ```bash
   open ios/Runner.xcworkspace
   ```

### Step 2: Configure Signing & Capabilities
1. In Xcode, select the **Runner** project in the left sidebar
2. Select the **Runner** target
3. Go to **Signing & Capabilities** tab
4. Check **"Automatically manage signing"**
5. Select your **Team** (your Apple Developer account)
6. Xcode will automatically create/select a provisioning profile

### Step 3: Set Build Configuration
1. In the top toolbar, click on the scheme selector (next to the play/stop buttons)
2. Select **"Any iOS Device"** or your connected device
3. Make sure the scheme is set to **"Runner"**

### Step 4: Archive the App
1. Go to **Product** → **Archive**
2. Wait for the build to complete (this may take several minutes)
3. The Organizer window will open automatically when the archive is complete

### Step 5: Export for Testing
1. In the Organizer window, select your archive
2. Click **"Distribute App"**
3. Choose **"Ad Hoc"** (for testing on specific devices) or **"Development"** (for development testing)
4. Click **Next**
5. Select your distribution options:
   - For **Ad Hoc**: You'll need to register device UDIDs
   - For **Development**: Uses your development certificate
6. Click **Next**
7. Review the summary and click **Export**
8. Choose a location to save the `.ipa` file
9. Click **Export**

### Step 6: Install on Device
1. Connect your iOS device via USB
2. Open **Finder** (or iTunes on older macOS)
3. Select your device
4. Drag the `.ipa` file to the device
5. Or use **Xcode** → **Window** → **Devices and Simulators** → Select device → **Installed Apps** → Click **+** → Select the `.ipa`

## Method 2: Using Flutter Command (Alternative)

If you want to build via command line first:

```bash
# Update CocoaPods first (if needed)
sudo gem install cocoapods

# Then build
cd "/Volumes/Transcend/Testing Employee Face Scan project/employee_face_scan_project"
flutter build ios --release
```

Then follow Steps 2-6 from Method 1 in Xcode.

## Important Notes

1. **Bundle Identifier**: Currently set to `com.example.employeeFaceScanProject`
   - You may want to change this to your own identifier in Xcode
   - Go to: Runner target → General → Bundle Identifier

2. **Permissions**: Your app requires:
   - Camera access (already configured in Info.plist)
   - Photo library access (already configured in Info.plist)

3. **Testing Distribution Options**:
   - **Ad Hoc**: Install on up to 100 registered devices
   - **Development**: Install on devices registered to your developer account
   - **TestFlight**: For beta testing (requires App Store Connect setup)

4. **Device Registration**: For Ad Hoc distribution, register device UDIDs at:
   - https://developer.apple.com/account/resources/devices/list

## Troubleshooting

### Module 'camera_avfoundation' not found Error

This error occurs when CocoaPods dependencies aren't properly installed. Fix it by:

**Option 1: Run the fix script (Recommended)**
```bash
./fix_cocoapods.sh
```

**Option 2: Manual fix**
1. Update CocoaPods:
   ```bash
   # If installed via Homebrew:
   brew upgrade cocoapods
   
   # Or if installed via gem:
   sudo gem install cocoapods
   ```

2. Clean and reinstall:
   ```bash
   flutter clean
   flutter pub get
   cd ios
   rm -rf Pods Podfile.lock
   pod install
   ```

3. In Xcode:
   - Product → Clean Build Folder (Shift+Cmd+K)
   - Close and reopen `ios/Runner.xcworkspace`
   - Try building again

**Important**: Make sure you're opening `Runner.xcworkspace` (NOT `.xcodeproj`) in Xcode!

### Other Issues

- **CocoaPods Issues**: If you see pod errors, try:
  ```bash
  cd ios
  pod deintegrate
  pod install
  ```

- **Signing Errors**: Make sure you're signed in to Xcode with your Apple ID:
  - Xcode → Settings → Accounts → Add your Apple ID

- **Build Errors**: Clean the build folder:
  - Xcode → Product → Clean Build Folder (Shift+Cmd+K)

