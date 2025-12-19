import 'package:flutter/material.dart';
import 'package:cometchat_chat_uikit/cometchat_chat_uikit.dart';

import 'config/cometchat_config.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const AIAssistantChatApp());
}

class AIAssistantChatApp extends StatelessWidget {
  const AIAssistantChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Assistant Chat - CometChat Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // Custom styling can be added when CometChatAiAssistantBubbleStyle is available
      ),
      debugShowCheckedModeBanner: false,
      home: const CometChatInitializer(),
    );
  }
}

/// Widget responsible for initializing CometChat UIKit
class CometChatInitializer extends StatefulWidget {
  const CometChatInitializer({super.key});

  @override
  State<CometChatInitializer> createState() => _CometChatInitializerState();
}

class _CometChatInitializerState extends State<CometChatInitializer> {
  bool _isInitializing = true;
  String _initStatus = "Initializing CometChat UIKit...";

  @override
  void initState() {
    super.initState();
    _initializeCometChat();
  }

  /// Initialize CometChat UIKit with configuration
  Future<void> _initializeCometChat() async {
    try {
      // Validate configuration
      if (CometChatConfig.appId == "YOUR_APP_ID_HERE" ||
          CometChatConfig.region == "YOUR_REGION_HERE" ||
          CometChatConfig.authKey == "YOUR_AUTH_KEY_HERE") {
        setState(() {
          _initStatus = "❌ Please configure your CometChat credentials in config/cometchat_config.dart";
          _isInitializing = false;
        });
        return;
      }

      // Configure UIKit settings
      UIKitSettings uiKitSettings = (UIKitSettingsBuilder()
            ..subscriptionType = CometChatSubscriptionType.allUsers
            ..region = CometChatConfig.region
            ..autoEstablishSocketConnection = true
            ..appId = CometChatConfig.appId)
          .build();

      // Initialize CometChat UIKit
      await CometChatUIKit.init(
        uiKitSettings: uiKitSettings,
      )?.then((result) {
        setState(() {
          _initStatus = "✅ CometChat UIKit Initialized Successfully";
          _isInitializing = false;
        });
        print("CometChat UIKit initialization successful: $result");
        
        // Navigate to login screen after successful initialization
        _navigateToLogin();
      }).catchError((error) {
        setState(() {
          _initStatus = "❌ CometChat UIKit Initialization Failed: ${error.toString()}";
          _isInitializing = false;
        });
        print("CometChat UIKit initialization failed: ${error.toString()}");
      });
    } catch (e) {
      setState(() {
        _initStatus = "❌ Initialization Error: ${e.toString()}";
        _isInitializing = false;
      });
      print("CometChat UIKit initialization error: ${e.toString()}");
    }
  }

  /// Navigate to login screen
  void _navigateToLogin() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const LoginScreen(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // CometChat Logo/Icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const Icon(
                  Icons.chat_bubble,
                  color: Colors.white,
                  size: 40,
                ),
              ),
              
              const SizedBox(height: 32),
              
              // App Title
              const Text(
                'AI Assistant Chat',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              
              const SizedBox(height: 8),
              
              const Text(
                'Powered by CometChat UIKit',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              
              const SizedBox(height: 48),
              
              // Loading Indicator
              if (_isInitializing)
                const CircularProgressIndicator(
                  color: Colors.blue,
                ),
              
              const SizedBox(height: 24),
              
              // Status Text
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  _initStatus,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}