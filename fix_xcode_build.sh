#!/bin/bash

# Fix Xcode build errors for iOS Flutter project

echo "🔧 Fixing Xcode build configuration..."

cd "$(dirname "$0")"

# Step 1: Clean everything
echo ""
echo "1️⃣ Cleaning Flutter build..."
flutter clean

echo ""
echo "2️⃣ Getting Flutter dependencies..."
flutter pub get

# Step 2: Clean and reinstall pods
echo ""
echo "3️⃣ Cleaning and reinstalling CocoaPods..."
cd ios
rm -rf Pods Podfile.lock
export LANG=en_US.UTF-8
pod install

# Step 3: Clean Xcode derived data
echo ""
echo "4️⃣ Cleaning Xcode derived data..."
rm -rf ~/Library/Developer/Xcode/DerivedData/*

echo ""
echo "✅ Setup complete!"
echo ""
echo "📱 Next steps in Xcode:"
echo "   1. Close Xcode completely"
echo "   2. Open: ios/Runner.xcworkspace (NOT .xcodeproj!)"
echo "   3. Product → Clean Build Folder (Shift+Cmd+K)"
echo "   4. Product → Build (Cmd+B)"
echo ""
echo "⚠️  Important: Make sure you're opening the .xcworkspace file!"


