# Fix "Developer App Certificate is not trusted" on iPhone

## ✅ Step-by-Step Fix

### Step 1: Remove Old Trust (If Any)

1. On your iPhone, go to **Settings** → **General** → **VPN & Device Management**
   - (On older iOS: **Settings** → **General** → **Device Management** or **Profiles & Device Management**)

2. If you see your developer account listed, tap it
3. Tap **Remove Management** or **Delete App**
4. Confirm removal

### Step 2: Reinstall the App

1. In Xcode, make sure your iPhone is selected as the target device
2. **Product** → **Clean Build Folder** (Shift+Cmd+K)
3. **Product** → **Run** (Cmd+R) or click the Play button
4. Wait for the app to install on your iPhone

### Step 3: Trust the Certificate (On iPhone)

1. On your iPhone, go to **Settings** → **General** → **VPN & Device Management**
2. You should see your developer account: **"Apple Development: Kyaw Zin Thet"** or similar
3. Tap on it
4. Tap **Trust "[Your Name]"** or **Trust "Apple Development: Kyaw Zin Thet"**
5. Tap **Trust** again to confirm

### Step 4: Launch the App

1. On your iPhone, find the app icon
2. Tap to launch it
3. If you see a message about untrusted developer, go back to Step 3

## 🔧 Alternative: Re-sign the App

If trusting doesn't work, try re-signing:

### In Xcode:

1. Select **Runner** project → **Runner** target
2. Go to **Signing & Capabilities** tab
3. **Uncheck** "Automatically manage signing"
4. Wait a moment
5. **Check** "Automatically manage signing" again
6. Select your **Team** again
7. Xcode will regenerate the provisioning profile
8. **Product** → **Clean Build Folder** (Shift+Cmd+K)
9. **Product** → **Run** (Cmd+R)

## 🎯 Quick Fix Checklist

- [ ] Removed old trust/certificate from iPhone Settings
- [ ] Reinstalled app from Xcode
- [ ] Went to Settings → General → VPN & Device Management
- [ ] Found developer certificate
- [ ] Tapped "Trust" twice
- [ ] Launched app on iPhone

## ⚠️ Common Issues

### Issue: Certificate doesn't appear in Settings

**Fix:**
1. Make sure the app was successfully installed
2. Try launching the app once (it will fail, but this makes the certificate appear)
3. Then go to Settings → VPN & Device Management

### Issue: "Trust" button is grayed out

**Fix:**
1. Make sure you're connected to internet
2. Restart your iPhone
3. Try again

### Issue: Certificate keeps showing as untrusted

**Fix:**
1. In Xcode, go to **Signing & Capabilities**
2. Remove and re-add your Team
3. Clean build folder
4. Reinstall app

## 🔄 Complete Reset Method

If nothing works:

1. **On iPhone:**
   - Delete the app
   - Settings → General → VPN & Device Management → Remove all developer certificates

2. **In Xcode:**
   - Xcode → Settings → Accounts
   - Select your Apple ID
   - Remove account (click minus button)
   - Add it back (click plus button)
   - Go to Signing & Capabilities → Select Team again

3. **Rebuild:**
   - Product → Clean Build Folder
   - Product → Run

4. **On iPhone:**
   - Settings → General → VPN & Device Management
   - Trust the new certificate

## ✅ Success Indicators

When it's working:
- App launches on iPhone without errors
- No "untrusted developer" message
- Certificate shows as "Verified" in Settings


