# Fix: App Won't Open on iPhone After Installation

## 🎯 Most Common Solution (90% of cases)

The app is installed but won't open because the developer certificate needs to be trusted.

### Quick Fix Steps:

1. **On your iPhone:**
   - Open **Settings** app
   - Go to **General**
   - Scroll down and tap **VPN & Device Management**
     - (On older iOS versions: **Device Management** or **Profiles & Device Management**)

2. **Find your developer certificate:**
   - You should see a section called **"Developer App"** or **"Enterprise App"**
   - Under it, you'll see your developer account name (e.g., "Apple Development: [Your Name]")
   - Tap on it

3. **Trust the certificate:**
   - Tap **Trust "[Your Name]"** or **Trust "Apple Development: [Your Name]"**
   - A confirmation popup will appear
   - Tap **Trust** again to confirm

4. **Launch the app:**
   - Go back to your home screen
   - Find the app icon
   - Tap to open it - it should work now!

## 🔧 If Certificate Doesn't Appear

If you don't see the certificate in Settings:

1. **Try launching the app once** (it will fail, but this makes the certificate appear)
2. Then go back to **Settings → General → VPN & Device Management**
3. The certificate should now be visible

## 🔄 Alternative: Reinstall and Trust

If the above doesn't work:

1. **On iPhone:**
   - Delete the app (long press icon → Remove App)
   - Go to **Settings → General → VPN & Device Management**
   - Remove any existing developer certificates

2. **In Xcode:**
   - Make sure your iPhone is selected as target device
   - **Product → Clean Build Folder** (Shift+Cmd+K)
   - **Product → Run** (Cmd+R) to reinstall

3. **On iPhone:**
   - After installation, go to **Settings → General → VPN & Device Management**
   - Trust the certificate (follow steps above)

## ⚠️ Common Error Messages

### "Untrusted Developer"
- **Fix:** Go to Settings → General → VPN & Device Management → Trust the certificate

### "Unable to Verify App"
- **Fix:** Same as above - trust the developer certificate

### App Crashes Immediately
- **Fix:** Check Xcode console for errors
- Make sure all permissions are granted (Camera, Photo Library)
- Verify the app was built correctly

## ✅ Success Indicators

When it's working:
- ✅ App launches without any error message
- ✅ No "untrusted developer" popup
- ✅ Certificate shows as "Verified" in Settings → VPN & Device Management

## 🆘 Still Not Working?

If the app still won't open after trusting the certificate:

1. **Check Xcode Console:**
   - In Xcode, go to **View → Debug Area → Activate Console**
   - Look for error messages when you try to launch

2. **Verify Code Signing:**
   - In Xcode, select **Runner** project → **Runner** target
   - Go to **Signing & Capabilities** tab
   - Make sure:
     - ✅ "Automatically manage signing" is checked
     - ✅ Your **Team** is selected
     - ✅ No red error messages

3. **Check Device Trust:**
   - Make sure your iPhone is unlocked
   - When first connecting, iPhone should show "Trust This Computer?" - tap **Trust**

4. **Rebuild:**
   - **Product → Clean Build Folder** (Shift+Cmd+K)
   - **Product → Run** (Cmd+R)

## 📱 Quick Reference

**Path on iPhone:**
```
Settings → General → VPN & Device Management → [Your Developer Account] → Trust
```

**On older iOS versions:**
```
Settings → General → Device Management → [Your Developer Account] → Trust
```

