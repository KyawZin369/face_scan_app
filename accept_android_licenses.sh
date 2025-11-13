#!/bin/bash
# Script to accept Android SDK licenses

echo "Accepting Android SDK licenses..."

# Try to find sdkmanager
SDKMANAGER=""
if [ -f "/usr/local/bin/sdkmanager" ]; then
    SDKMANAGER="/usr/local/bin/sdkmanager"
elif [ -f "$HOME/Library/Android/sdk/cmdline-tools/latest/bin/sdkmanager" ]; then
    SDKMANAGER="$HOME/Library/Android/sdk/cmdline-tools/latest/bin/sdkmanager"
elif [ -f "$HOME/Library/Android/sdk/tools/bin/sdkmanager" ]; then
    SDKMANAGER="$HOME/Library/Android/sdk/tools/bin/sdkmanager"
fi

if [ -n "$SDKMANAGER" ]; then
    echo "Found sdkmanager at: $SDKMANAGER"
    yes | "$SDKMANAGER" --licenses
else
    echo "sdkmanager not found. Please accept licenses manually:"
    echo ""
    echo "Option 1: Using Android Studio"
    echo "  1. Open Android Studio"
    echo "  2. Go to Tools > SDK Manager"
    echo "  3. Go to SDK Tools tab"
    echo "  4. Check 'Show Package Details'"
    echo "  5. Install NDK (Side by side) 27.0.12077973"
    echo "  6. Accept all licenses when prompted"
    echo ""
    echo "Option 2: Manual license file creation"
    echo "  Run this command (requires sudo):"
    echo "  sudo mkdir -p /usr/local/Caskroom/android-platform-tools/35.0.2/licenses"
    echo "  echo '24333f8a63b6825ea9c5514f83c2829b004d1fee' | sudo tee /usr/local/Caskroom/android-platform-tools/35.0.2/licenses/android-sdk-license"
    echo ""
    echo "Option 3: Use Flutter doctor"
    echo "  flutter doctor --android-licenses"
fi



