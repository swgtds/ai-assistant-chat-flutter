# AI Assistant Chat Flutter - Quick Start Guide

## 🚀 Quick Setup (5 minutes)

### Step 1: Get CometChat Credentials
1. Go to [CometChat Dashboard](https://app.cometchat.com/)
2. Sign up or log in
3. Create a new app or use existing
4. Go to **API Keys** section
5. Note down:
   - App ID
   - Region (us/eu/in) 
   - Auth Key

### Step 2: Configure App
1. Open `lib/config/cometchat_config.dart`
2. Replace these values:
```dart
static const String appId = "YOUR_APP_ID_HERE";      // Replace with your App ID
static const String region = "YOUR_REGION_HERE";     // Replace with your Region  
static const String authKey = "YOUR_AUTH_KEY_HERE";  // Replace with your Auth Key
```

### Step 3: Run the App
```bash
flutter pub get
flutter run
```

## 🎯 How to Test AI Assistant Features

### 1. Launch the App
- App will initialize CometChat automatically
- If you see "Please configure credentials" - update config file

### 2. Choose Experience
**Option A: Chat with AI Assistant**
- Creates AI agent with role "@agentic"
- Enables AI-specific features
- Custom styling and behavior

**Option B: Login as Test User** 
- Regular user account
- Can chat with AI assistant

### 3. Test AI Features
- Send messages to AI assistant
- Use chat history button to see previous conversations
- Start new chat sessions
- Experience AI-specific styling

## 🔥 Key AI Features Demonstrated

✅ **AI Agent Detection**: Role-based UI customization
✅ **Custom Styling**: AI-specific themes and colors  
✅ **Chat History**: Browse and resume conversations
✅ **Contextual Responses**: AI maintains conversation context
✅ **Smart Navigation**: Seamless flow between screens

## 🛠 Troubleshooting

### "Initialization Failed"
- Double-check your CometChat credentials
- Ensure internet connection
- Verify App ID and Region are correct

### Build Errors
```bash
flutter clean
flutter pub get
flutter run
```

### Android Issues
- Verify `minSdkVersion 24` in `android/app/build.gradle`

### iOS Issues  
```bash
cd ios && pod install
```

## 📚 Next Steps

1. **Customize Styling**: Edit `lib/theme/ai_assistant_theme.dart`
2. **Add Features**: Extend AI functionality using CometChat extensions
3. **Production Setup**: Use Auth Tokens instead of Auth Key
4. **Deploy**: Build release versions for app stores

## 📖 Documentation Links

- [Full README](./README.md)
- [CometChat Flutter Docs](https://www.cometchat.com/docs/ui-kit/flutter/overview)
- [AI Agent Guide](https://www.cometchat.com/docs/ui-kit/flutter/guide-message-agentic-flow)