#!/bin/bash

# Fix encoding issues with CocoaPods
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

# Navigate to iOS directory
cd "$(dirname "$0")/ios"

echo "Installing CocoaPods dependencies..."
echo "This may take a few minutes..."

# Run pod install
pod install

echo ""
echo "✅ CocoaPods installation complete!"
echo ""
echo "Note: FFI warnings can be safely ignored."
echo "If you see network errors, check your internet connection and try again."




