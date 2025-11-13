# Fix Keychain Access Issue

## 🔐 Why "Allow" Button is Disabled

The "Allow" button is disabled when:
1. **Wrong password entered** - The password field shows a red X or error
2. **Keychain is locked** - The keychain needs to be unlocked first
3. **Password field is empty** - You must enter a password first

## ✅ Solutions

### Solution 1: Unlock Keychain First

1. Open **Keychain Access** app (Applications → Utilities → Keychain Access)
2. If it shows "Locked", click the lock icon and enter your **Mac login password**
3. Keep Keychain Access open
4. Go back to Xcode and try building again
5. When the prompt appears, enter your **Mac login password** and click "Allow"

### Solution 2: Check Password

Make sure you're entering:
- ✅ Your **Mac user account password** (the one you use to log into your Mac)
- ❌ NOT your Apple ID password
- ❌ NOT your iCloud password

### Solution 3: Reset Keychain Access

If the password is correct but still not working:

1. Open **Keychain Access**
2. Go to **Preferences** → **First Aid**
3. Click **Reset My Default Keychain**
4. Enter your Mac password when prompted
5. Restart your Mac
6. Try building again

### Solution 4: Manually Add Certificate

1. Open **Keychain Access**
2. Go to **login** keychain (left sidebar)
3. Look for **"Apple Development: Kyaw Zin Thet"**
4. If it's there but locked, double-click it
5. Enter your Mac password to unlock
6. Check **"Allow all applications to access this item"**
7. Save changes

### Solution 5: Re-download Certificate

1. In Xcode, go to **Xcode** → **Settings** → **Accounts**
2. Select your Apple ID
3. Select your team
4. Click **"Download Manual Profiles"**
5. Or remove and re-add your Apple ID account
6. Try building again

## 🎯 Quick Fix Steps

1. **Open Keychain Access** (Spotlight: Cmd+Space, type "Keychain Access")
2. **Unlock the keychain** if it's locked (click lock icon, enter Mac password)
3. **Go back to Xcode**
4. **Enter your Mac login password** in the prompt
5. **Click "Allow"** or "Always Allow"

## ⚠️ Common Mistakes

- Entering Apple ID password instead of Mac password
- Keychain is locked
- Password field has a typo (check for caps lock)

## 🔍 Verify Your Password

To make sure you're using the right password:
1. Lock your Mac (Control+Command+Q)
2. Unlock it with your password
3. That's the password you need to enter in the keychain prompt

## ✅ After Fixing

Once you successfully allow keychain access:
- The build should continue
- You may see the prompt 1-2 more times (click "Always Allow" to avoid future prompts)
- The app should install on your iPhone


