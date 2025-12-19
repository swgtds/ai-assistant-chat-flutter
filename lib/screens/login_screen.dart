import 'package:flutter/material.dart';
import 'package:cometchat_chat_uikit/cometchat_chat_uikit.dart';

import '../config/cometchat_config.dart';
import 'ai_assistant_chat_screen.dart';

/// Login screen that allows users to authenticate and create AI agents
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;
  String _statusMessage = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        title: const Text('CometChat AI Assistant'),
        backgroundColor: const Color(0xFF1A1A1A),
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              const Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.account_circle,
                      size: 80,
                      color: Colors.blueAccent,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Choose Your Experience',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Select how you want to use CometChat',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 40),
              
              // AI Assistant Login Button
              _buildLoginOption(
                title: '🤖 Chat with AI Assistant',
                subtitle: 'Experience intelligent AI-powered conversations',
                buttonText: 'Start AI Chat',
                color: Colors.blue,
                onPressed: () => _loginAsAIAgent(),
              ),
              
              const SizedBox(height: 20),
              
              // Regular User Login Button
              _buildLoginOption(
                title: '👤 Regular User Chat',
                subtitle: 'Join as a regular user for standard messaging',
                buttonText: 'Enter as User',
                color: Colors.green,
                onPressed: () => _loginAsRegularUser(),
              ),
              
              const SizedBox(height: 40),
              
              // Status Message
              if (_statusMessage.isNotEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue),
                  ),
                  child: Text(
                    _statusMessage,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              
              const SizedBox(height: 20),
              
              // Loading Indicator
              if (_isLoading)
                const Center(
                  child: CircularProgressIndicator(
                    color: Colors.blue,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoginOption({
    required String title,
    required String subtitle,
    required String buttonText,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isLoading ? null : onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                buttonText,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Login as AI Agent user
  Future<void> _loginAsAIAgent() async {
    setState(() {
      _isLoading = true;
      _statusMessage = 'Logging in to chat with AI Assistant...';
    });

    try {
      // Login as the regular user first
      User regularUser = User(
        uid: CometChatConfig.regularUserId,
        name: CometChatConfig.regularUserName,
      );

      // Try to create the user first (in case it doesn't exist)
      CometChat.createUser(
        regularUser,
        CometChatConfig.authKey,
        onSuccess: (user) {
          print('✅ Regular user created successfully: ${user.uid}');
          _performLoginForAIChat(regularUser);
        },
        onError: (error) {
          print('ℹ️ User might already exist, proceeding with login...');
          _performLoginForAIChat(regularUser);
        },
      );
    } catch (e) {
      setState(() {
        _statusMessage = 'Error creating user: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  /// Login as regular user
  Future<void> _loginAsRegularUser() async {
    setState(() {
      _isLoading = true;
      _statusMessage = 'Logging in as regular user...';
    });

    try {
      // Create regular user
      User regularUser = User(
        uid: CometChatConfig.testUserId,
        name: CometChatConfig.testUserName,
      );

      // Try to create the user first (in case it doesn't exist)
      CometChat.createUser(
        regularUser,
        CometChatConfig.authKey,
        onSuccess: (user) {
          print('✅ Regular user created successfully: ${user.uid}');
          _performLogin(regularUser);
        },
        onError: (error) {
          print('ℹ️ User might already exist, proceeding with login...');
          _performLogin(regularUser);
        },
      );
    } catch (e) {
      setState(() {
        _statusMessage = 'Error creating user: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  /// Perform login for AI chat (login as regular user, then navigate to AI chat)
  void _performLoginForAIChat(User user) async {
    try {
      CometChat.login(
        user.uid,
        CometChatConfig.authKey,
        onSuccess: (loggedInUser) {
          print('✅ User logged in successfully: ${loggedInUser.uid}');
          setState(() {
            _statusMessage = 'Login successful! Fetching AI agent details...';
          });
          
          // Fetch the actual AI agent details from CometChat
          _fetchAIAgentDetails();
        },
        onError: (error) {
          setState(() {
            _statusMessage = 'Login failed: ${error.toString()}';
            _isLoading = false;
          });
        },
      );
    } catch (e) {
      setState(() {
        _statusMessage = 'Login error: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  /// Fetch AI agent details from CometChat servers
  void _fetchAIAgentDetails() async {
    try {
      CometChat.getUser(
        CometChatConfig.aiAgentUserId,
        onSuccess: (User fetchedAgent) {
          print('✅ AI Agent fetched successfully: ${fetchedAgent.name}');
          setState(() {
            _statusMessage = 'AI Agent found: ${fetchedAgent.name}';
          });
          
          // Navigate to AI chat with the real agent details
          _navigateToAIChat(fetchedAgent);
        },
        onError: (error) {
          print('❌ Failed to fetch AI agent: ${error.toString()}');
          // Fallback: create a local user object if agent doesn't exist on server
          User fallbackAgent = User(
            uid: CometChatConfig.aiAgentUserId,
            name: CometChatConfig.aiAgentUserName,
            role: CometChatConfig.aiAgentUserRole,
          );
          
          setState(() {
            _statusMessage = 'Using fallback AI agent name: ${fallbackAgent.name}';
          });
          
          _navigateToAIChat(fallbackAgent);
        },
      );
    } catch (e) {
      print('❌ Error fetching AI agent: ${e.toString()}');
      // Fallback to local user object
      User fallbackAgent = User(
        uid: CometChatConfig.aiAgentUserId,
        name: CometChatConfig.aiAgentUserName,
        role: CometChatConfig.aiAgentUserRole,
      );
      _navigateToAIChat(fallbackAgent);
    }
  }

  /// Perform the actual login
  void _performLogin(User user) async {
    try {
      CometChat.login(
        user.uid,
        CometChatConfig.authKey,
        onSuccess: (loggedInUser) {
          print('✅ User logged in successfully: ${loggedInUser.uid}');
          setState(() {
            _statusMessage = 'Login successful! Redirecting...';
          });
          
          // Navigate to AI Assistant chat screen
          _navigateToChat(loggedInUser);
        },
        onError: (error) {
          setState(() {
            _statusMessage = 'Login failed: ${error.toString()}';
            _isLoading = false;
          });
        },
      );
    } catch (e) {
      setState(() {
        _statusMessage = 'Login error: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  /// Navigate to AI chat screen
  void _navigateToAIChat(User aiAgent) {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => AIAssistantChatScreen(user: aiAgent),
          ),
        );
      }
    });
  }

  /// Navigate to chat screen
  void _navigateToChat(User user) {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => AIAssistantChatScreen(user: user),
          ),
        );
      }
    });
  }
}