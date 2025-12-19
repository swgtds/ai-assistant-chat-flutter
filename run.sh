#!/bin/bash

# AI Assistant Chat Flutter - Setup and Run Script

echo "🚀 AI Assistant Chat Flutter - Setup Script"
echo "==========================================="
echo ""

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter not found. Please install Flutter first:"
    echo "   https://docs.flutter.dev/get-started/install"
    exit 1
fi

echo "✅ Flutter found: $(flutter --version | head -n 1)"
echo ""

# Check if config is set up
CONFIG_FILE="lib/config/cometchat_config.dart"
if grep -q "YOUR_APP_ID_HERE" "$CONFIG_FILE" 2>/dev/null; then
    echo "⚠️  Configuration needed!"
    echo ""
    echo "Please update your CometChat credentials in:"
    echo "📁 $CONFIG_FILE"
    echo ""
    echo "Replace the following placeholders:"
    echo "  - YOUR_APP_ID_HERE"
    echo "  - YOUR_REGION_HERE"  
    echo "  - YOUR_AUTH_KEY_HERE"
    echo ""
    echo "Get these from: https://app.cometchat.com/"
    echo ""
    read -p "Press Enter when you've updated the config file..."
fi

echo "📦 Installing dependencies..."
flutter pub get

if [ $? -eq 0 ]; then
    echo "✅ Dependencies installed successfully!"
else
    echo "❌ Failed to install dependencies"
    exit 1
fi

echo ""
echo "🔨 Checking for connected devices..."
flutter devices

echo ""
echo "🎯 Starting the AI Assistant Chat app..."
echo ""

# Run the app
flutter run

echo ""
echo "🏁 App session completed!"
echo ""
echo "📚 For more help, see:"
echo "  - README.md"
echo "  - QUICKSTART.md"