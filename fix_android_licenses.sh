#!/bin/bash
# Script to fix Android SDK licenses without Android Studio

echo "=========================================="
echo "Fixing Android SDK Licenses"
echo "=========================================="
echo ""

# The build is looking for licenses here:
LICENSE_DIR="/usr/local/Caskroom/android-platform-tools/35.0.2/licenses"
LICENSE_FILE="$LICENSE_DIR/android-sdk-license"

echo "Creating license directory and file..."
echo "This requires sudo access (you'll be prompted for your password)"
echo ""

# Create directory and license file
sudo mkdir -p "$LICENSE_DIR"
echo "24333f8a63b6825ea9c5514f83c2829b004d1fee" | sudo tee "$LICENSE_FILE" > /dev/null

if [ -f "$LICENSE_FILE" ]; then
    echo "✅ License file created successfully!"
    echo "Location: $LICENSE_FILE"
    echo ""
    echo "Now you can build the release APK:"
    echo "  flutter build apk --release"
else
    echo "❌ Failed to create license file"
    echo "Please run this command manually:"
    echo "  sudo mkdir -p $LICENSE_DIR"
    echo "  echo '24333f8a63b6825ea9c5514f83c2829b004d1fee' | sudo tee $LICENSE_FILE"
fi



