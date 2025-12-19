import 'package:flutter/material.dart';

/// Color palette for AI Assistant chat
class AIColorPalette {
  static const Color aiBackground1 = Color(0xFFF8F9FA);
  static const Color aiBackground3 = Color(0xFFE3F2FD);
  static const Color aiBackground4 = Color(0xFFBBDEFB);
  static const Color aiTextPrimary = Color(0xFF141414);
  static const Color aiNeutral600 = Color(0xFF666666);
  static const Color aiBorderLight = Color(0xFFE0E0E0);
  static const Color aiTransparent = Colors.transparent;
}

/// Custom theme configuration for AI Assistant Chat
/// This class provides styling for AI-specific chat bubbles and UI elements
class AIAssistantTheme {
  
  /// Theme data for the entire app with AI Assistant custom styles
  static ThemeData getAppTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.blueAccent,
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AIColorPalette.aiBackground1,
        foregroundColor: AIColorPalette.aiTextPrimary,
        elevation: 0,
      ),
      // Add theme extensions
      extensions: const [
        // Custom styling will be handled via individual widget styles
      ],
    );
  }
}