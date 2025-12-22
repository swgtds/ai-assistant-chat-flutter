# AI Assistant Chat Flutter

A comprehensive Flutter sample app demonstrating CometChat AI Assistant integration with chat history management, contextual responses, and intelligent conversational AI capabilities.

![Flutter](https://img.shields.io/badge/Flutter-v3.0+-blue.svg)
![CometChat](https://img.shields.io/badge/CometChat-UIKit%20v5.2.5-green.svg)
![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20Android-lightgrey.svg)

## 🚀 Features

- **AI-Powered Chat Interface**: Intelligent conversational AI with contextual responses
- **Chat History Management**: Browse and resume previous AI conversation sessions  
- **Agent Detection**: Automatic AI agent recognition with role-based UI customization
- **Custom Styling**: AI-specific themes and bubble styles for enhanced user experience
- **Seamless Navigation**: Intuitive flow between chat screens and history
- **Real-time Messaging**: Live message streaming and real-time updates
- **Cross-Platform**: Full support for both iOS and Android platforms

## 📱 Screenshots

The app demonstrates:
- AI Assistant chat interface with custom styling
- Chat history screen with previous conversations
- User login with AI agent creation
- Real-time message streaming and responses

## 🛠 Prerequisites

Before running this app, ensure you have:

### Development Environment
- Flutter SDK 3.0 or higher
- Dart SDK 3.0 or higher  
- Android Studio / VS Code with Flutter plugin
- Xcode (for iOS development)

### Platform Requirements
- **Android**: API Level 24+ (Android 7.0)
- **iOS**: iOS 12.0+

### CometChat Account
- CometChat account (sign up at [CometChat Dashboard](https://app.cometchat.com/))
- CometChat App ID, Region, and Auth Key

## 📦 Installation

### 1. Clone the Repository

```bash
git clone https://github.com/swgtds/ai-assistant-chat-flutter
cd ai-assistant-chat-flutter
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure CometChat Credentials

1. Open `lib/config/cometchat_config.dart`
2. Replace the placeholder values with your actual CometChat credentials:

```dart
class CometChatConfig {
  static const String appId = "YOUR_ACTUAL_APP_ID";      // From CometChat Dashboard
  static const String region = "YOUR_ACTUAL_REGION";     // e.g., "us", "eu", "in"  
  static const String authKey = "YOUR_ACTUAL_AUTH_KEY";  // From CometChat Dashboard
  
  // Keep these default values for AI Agent functionality
  static const String aiAgentUserId = "ai-assistant";
  static const String aiAgentUserName = "AI Assistant";
  static const String aiAgentUserRole = "@agentic";      // Required for AI features
}
```

### 4. Get Your CometChat Credentials

1. **Sign up/Login**: Go to [CometChat Dashboard](https://app.cometchat.com/)
2. **Create App**: Create a new app or use existing one
3. **Get Credentials**: Navigate to "API Keys" section and note:
   - **App ID**: Your unique application identifier
   - **Region**: Your app's region (us/eu/in)  
   - **Auth Key**: For development/testing (use Auth Token in production)

### 5. Platform-Specific Setup

#### Android Setup
No additional setup required - `build.gradle` is already configured with:
- `minSdkVersion 24`
- Multidex support
- CometChat-specific configurations

#### iOS Setup  
No additional setup required - `Podfile` is already configured with:
- iOS 12.0 deployment target
- Required framework configurations
- CometChat compatibility settings

### 6. Font Setup (Optional)

The app uses TimesNewRoman font for custom styling:

1. Download TimesNewRoman.ttf from a legitimate source
2. Place it in the `fonts/` directory
3. Or update `pubspec.yaml` and theme files to use a different font

## 🏃‍♂️ Running the App

### Development Mode

```bash
# Run on connected device/emulator
flutter run

# Run with hot reload
flutter run --debug

# Run on specific device
flutter run -d <device-id>
```

### Release Mode

```bash
# Build and run release version
flutter run --release

# Build APK (Android)
flutter build apk --release

# Build iOS app
flutter build ios --release
```

## 🎯 Usage Guide

### 1. App Initialization
- App starts with CometChat initialization
- Validates credentials and shows initialization status
- Displays configuration errors if credentials are missing

### 2. User Authentication  
Choose your experience:

**Option A: AI Assistant Chat**
- Tap "Chat with AI Assistant" 
- Creates/logs in as an AI agent with role "@agentic"
- Enables AI-specific features and styling

**Option B: Regular User**
- Tap "Login as Test User"
- Creates/logs in as a regular user
- Sets up AI agent for conversation

### 3. AI Assistant Features

#### Chat Interface
- **AI-Specific Styling**: Custom colors, borders, and layouts for AI chats
- **Smart Placeholder**: "Ask anything..." prompt for AI interactions  
- **Contextual Responses**: AI maintains conversation context
- **Real-time Streaming**: Live message updates and responses

#### Chat History
- Access via chat history button in header
- Browse previous AI conversation sessions  
- Resume any previous conversation with full context
- Start new chat sessions from history screen

#### Navigation Flow
```
Login Screen → AI Chat Screen ⇄ Chat History Screen
             ↓
         New Chat Session
```

## 🏗 Project Structure

```
lib/
├── config/
│   └── cometchat_config.dart          # CometChat credentials configuration
├── screens/  
│   ├── login_screen.dart              # User authentication and setup
│   └── ai_assistant_chat_screen.dart  # Main AI chat interface
├── theme/
│   └── ai_assistant_theme.dart        # AI-specific styling and themes
└── main.dart                          # App initialization and setup

android/
├── app/
│   └── build.gradle                   # Android configuration (minSdk 24)

ios/  
└── Podfile                            # iOS configuration (iOS 12.0+)

fonts/
└── README_FONTS.md                    # Font setup instructions
```

## 🎨 Customization

### Theme Customization

Modify `lib/theme/ai_assistant_theme.dart` to customize:

- **AI Color Palette**: Background colors, text colors, borders
- **Message Bubbles**: Custom styling for AI vs user messages  
- **Chat Interface**: Header, composer, and list styling
- **Typography**: Font families, sizes, and weights

### AI Configuration

Update `lib/config/cometchat_config.dart` to modify:

- **AI Agent Properties**: User ID, name, role
- **User Configuration**: Test user credentials
- **App Settings**: CometChat app credentials

## 🔧 Troubleshooting

### Common Issues

**1. Initialization Failed**
- ✅ Verify CometChat credentials are correct
- ✅ Check internet connection
- ✅ Ensure App ID and Region match your CometChat app

**2. Build Errors**  
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

**3. Android Build Issues**
- ✅ Verify `minSdkVersion 24` in `android/app/build.gradle`
- ✅ Check Android SDK and build tools are up to date

**4. iOS Build Issues**
- ✅ Run `cd ios && pod install`  
- ✅ Verify iOS deployment target is 12.0+
- ✅ Clean Xcode build folder

**5. Font Issues**
- ✅ Add TimesNewRoman.ttf to `fonts/` directory
- ✅ Or update theme to use different font family

### Debug Information

Enable debug logs by adding to your `main()` function:
```dart
void main() {
  // Enable debug logs
  CometChat.setLogLevel("DEBUG");
  runApp(const AIAssistantChatApp());
}
```

## 📖 API Reference

### Key Components

- **`CometChatMessageHeader`**: Custom app bar with AI-specific styling
- **`CometChatMessageList`**: Message display with AI conversation support  
- **`CometChatMessageComposer`**: Input interface with AI-optimized placeholders
- **`CometChatAIAssistantChatHistory`**: Chat history management component

### CometChat Features Used

- **User Management**: Creating and authenticating AI agents
- **Message Threading**: Parent-child message relationships for context
- **Real-time Messaging**: Live message updates and streaming
- **Custom Styling**: Theme extensions and custom UI components

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)  
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙋‍♀️ Support

### Documentation
- [CometChat Flutter Documentation](https://www.cometchat.com/docs/ui-kit/flutter/overview)
- [AI Agent Integration Guide](https://www.cometchat.com/docs/ui-kit/flutter/guide-message-agentic-flow)
- [Flutter Documentation](https://docs.flutter.dev/)

### Get Help
- [CometChat Support](https://help.cometchat.com/)
- [CometChat Community](https://community.cometchat.com/) 
- [Flutter Community](https://flutter.dev/community)

### Useful Links
- [CometChat Dashboard](https://app.cometchat.com/)
- [CometChat GitHub](https://github.com/cometchat)
- [Flutter GitHub](https://github.com/flutter/flutter)

---

**Built with ❤️ using Flutter and CometChat UIKit**