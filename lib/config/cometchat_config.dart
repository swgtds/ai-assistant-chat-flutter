/// CometChat Configuration
/// 
/// Replace the placeholder values with your actual CometChat credentials:
/// - Get your App ID from CometChat Dashboard
/// - Get your Region from CometChat Dashboard  
/// - Get your Auth Key from CometChat Dashboard (for POC/development)
/// 
/// For production apps, use Auth Token method instead of Auth Key
class CometChatConfig {
  /// Your CometChat Application ID
  /// Get this from: Dashboard > Your App > API Keys
  static const String appId = "275166c6886e4a4d";
  
  /// Your CometChat Application Region
  /// Available regions: "us", "eu", "in", etc.
  /// Get this from: Dashboard > Your App > API Keys
  static const String region = "in";
  
  /// Your CometChat Auth Key (for development/POC only)
  /// Get this from: Dashboard > Your App > API Keys
  /// Note: For production, use Auth Token method instead
  static const String authKey = "30b8ed1aeff456bc57de6b1d7e5a8dd7ea5464bc";
  
  /// Sample AI Agent User Configuration
  /// The user role must be "@agentic" to enable AI Assistant features
  /// Note: This should be a USER ID, not a BOT ID. Bots cannot be used for authentication.
  static const String aiAgentUserId = "cometchat-uid-1";
  static const String aiAgentUserName = "AI Assistant";
  static const String aiAgentUserRole = "@agentic";
  
  /// AI Bot Configuration (the actual bot that responds)
  /// This is the bot ID that will provide AI responses
  static const String aiBotId = "fd015ad9-692a-409b-a05c-f4a12b2f05ba";
  
  /// Sample Regular User Configuration for testing
  static const String testUserId = "test-user";
  static const String testUserName = "Test User";
}