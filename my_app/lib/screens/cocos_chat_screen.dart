import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// CoCo Chat Screen
/// AI-powered chatbot interface for agricultural assistance
/// Provides intelligent responses for coconut farming questions
class CocosChatScreen extends StatefulWidget {
  final String userName;
  final String userRole;

  const CocosChatScreen({
    super.key,
    required this.userName,
    required this.userRole,
  });

  @override
  State<CocosChatScreen> createState() => _CocosChatScreenState();
}

class _CocosChatScreenState extends State<CocosChatScreen>
    with TickerProviderStateMixin {
  
  // Controllers
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  
  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _slideController;
  
  // Animations
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // Chat state
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;
  bool _isVoiceEnabled = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _addWelcomeMessage();
  }

  /// Initialize animations for smooth UI transitions
  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    // Start animations
    _fadeController.forward();
    _slideController.forward();
  }

  /// Add welcome message from CoCo
  void _addWelcomeMessage() {
    final welcomeMessage = ChatMessage(
      text: "Hello ${widget.userName}! 🥥\n\nI'm CoCo, your intelligent farming assistant. I'm here to help you with:\n\n• Disease identification and treatment\n• Fertilizer recommendations\n• Best farming practices\n• Weather-related advice\n• Pest control solutions\n\nHow can I assist you today?",
      isUser: false,
      timestamp: DateTime.now(),
    );

    setState(() {
      _messages.add(welcomeMessage);
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  /// Send message and get AI response
  Future<void> _sendMessage() async {
    final messageText = _messageController.text.trim();
    if (messageText.isEmpty) return;

    // Add user message
    final userMessage = ChatMessage(
      text: messageText,
      isUser: true,
      timestamp: DateTime.now(),
    );

    setState(() {
      _messages.add(userMessage);
      _isTyping = true;
    });

    _messageController.clear();
    _scrollToBottom();

    // Simulate AI processing delay
    await Future.delayed(const Duration(seconds: 2));

    // Generate AI response
    final aiResponse = _generateAIResponse(messageText);
    final aiMessage = ChatMessage(
      text: aiResponse,
      isUser: false,
      timestamp: DateTime.now(),
    );

    setState(() {
      _messages.add(aiMessage);
      _isTyping = false;
    });

    _scrollToBottom();
  }

  /// Generate AI response based on user message
  String _generateAIResponse(String userMessage) {
    final message = userMessage.toLowerCase();

    // Disease-related responses
    if (message.contains('disease') || message.contains('sick') || message.contains('infection')) {
      return "🌿 For disease identification, I recommend:\n\n• Take clear photos of affected leaves\n• Check for common symptoms like yellowing, spots, or wilting\n• Consider recent weather conditions\n• Apply appropriate fungicides if needed\n\nWould you like specific treatment recommendations for a particular disease?";
    }

    // Fertilizer-related responses
    if (message.contains('fertilizer') || message.contains('nutrition') || message.contains('feeding')) {
      return "🌱 For healthy coconut trees, I suggest:\n\n• Use balanced NPK fertilizer (16:16:16)\n• Apply organic compost regularly\n• Ensure proper drainage\n• Consider soil testing for precise recommendations\n\nThe best time for fertilizing is during the rainy season. How old are your coconut trees?";
    }

    // Weather-related responses
    if (message.contains('weather') || message.contains('rain') || message.contains('drought')) {
      return "🌦️ Weather management tips:\n\n• Monitor rainfall patterns closely\n• Ensure proper irrigation during dry spells\n• Protect young trees from strong winds\n• Plan harvesting around weather forecasts\n\nWould you like specific advice for current weather conditions in your area?";
    }

    // Pest control responses
    if (message.contains('pest') || message.contains('insect') || message.contains('bug')) {
      return "🐛 For pest management:\n\n• Regular inspection of leaves and trunk\n• Use organic neem oil spray\n• Maintain clean plantation environment\n• Consider beneficial insects for natural control\n\nWhat type of pests are you observing? This will help me provide targeted solutions.";
    }

    // General farming practices
    if (message.contains('planting') || message.contains('growing') || message.contains('care')) {
      return "🥥 General coconut farming tips:\n\n• Plant in well-draining soil\n• Maintain 7-8 meter spacing between trees\n• Regular weeding and mulching\n• Proper pruning of dead fronds\n\nFor best results, choose improved varieties suited to your climate. Do you need guidance on any specific aspect?";
    }

    // Default response
    return "🤖 Thank you for your question! I'm here to help with coconut farming. You can ask me about:\n\n• Disease diagnosis and treatment\n• Fertilizer and nutrition\n• Weather-related advice\n• Pest control methods\n• General farming practices\n\nCould you please be more specific about what you'd like to know?";
  }

  /// Scroll to bottom of chat
  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  /// Show help dialog for chat usage
  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.9,
            constraints: const BoxConstraints(maxHeight: 600),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Color(0xFF4A7C59),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Text(
                        'How to use CoCo AI Chat',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                // Content with PageView for tutorial sections
                Expanded(
                  child: _buildTutorialPageView(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Build tutorial page view with different sections
  Widget _buildTutorialPageView() {
    return StatefulBuilder(
      builder: (context, setState) {
        PageController pageController = PageController();
        int currentPage = 0;

        return Column(
          children: [
            Expanded(
              child: PageView(
                controller: pageController,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                children: [
                  _buildTutorialPage(
                    icon: Icons.chat_bubble_outline,
                    title: 'Text Interaction',
                    instructions: [
                      'Type your agricultural questions in the text field.',
                      'Press Enter or tap Send to get instant responses',
                      'Clear, specific questions to better answers',
                      'You can ask about crops, diseases, farming technique and more'
                    ],
                  ),
                  _buildTutorialPage(
                    icon: Icons.mic,
                    title: 'Voice Commands',
                    instructions: [
                      'Tap and hold the microphone icon to start speaking',
                      'Release when you\'re done speaking',
                      'Speak clearly and naturally',
                      'The AI will process your voice input and respond'
                    ],
                  ),
                  _buildTutorialPage(
                    icon: Icons.camera_alt,
                    title: 'Disease Detection',
                    instructions: [
                      'Use the camera icon to scan the leaf',
                      'Take clear, well-lit photos',
                      'Focus on affected areas',
                      'Get instant disease diagnosis and treatment suggestion'
                    ],
                  ),
                ],
              ),
            ),
            // Navigation dots and buttons
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Previous button
                  currentPage > 0
                      ? TextButton.icon(
                          onPressed: () {
                            pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Previous'),
                        )
                      : const SizedBox(width: 80),
                  // Page indicators
                  Row(
                    children: List.generate(3, (index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: currentPage == index
                              ? const Color(0xFF4A7C59)
                              : Colors.grey[300],
                        ),
                      );
                    }),
                  ),
                  // Next/Done button
                  currentPage < 2
                      ? TextButton.icon(
                          onPressed: () {
                            pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          icon: const Icon(Icons.arrow_forward),
                          label: const Text('Next'),
                        )
                      : TextButton.icon(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.check),
                          label: const Text('Done'),
                        ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  /// Build individual tutorial page
  Widget _buildTutorialPage({
    required IconData icon,
    required String title,
    required List<String> instructions,
  }) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 20),
          // Icon
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 40,
              color: const Color(0xFF4A7C59),
            ),
          ),
          const SizedBox(height: 24),
          // Title
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 24),
          // Instructions
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: instructions.map((instruction) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 6, right: 12),
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFF4A7C59),
                          shape: BoxShape.circle,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          instruction,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isTablet = screenSize.width > 600;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFF4A7C59),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
        title: Row(
          children: [
            // CoCo avatar
            Container(
              width: isTablet ? 45 : 40,
              height: isTablet ? 45 : 40,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                Icons.smart_toy,
                color: const Color(0xFF4A7C59),
                size: isTablet ? 28 : 24,
              ),
            ),
            SizedBox(width: isTablet ? 16 : 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CoCo Chat AI',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isTablet ? 20 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'AI Farming Assistant',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: isTablet ? 14 : 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          // Help button
          IconButton(
            onPressed: () {
              _showHelpDialog();
            },
            icon: const Icon(
              Icons.help_outline,
              color: Colors.white,
            ),
          ),
          // Settings button
          IconButton(
            onPressed: () {
              // TODO: Implement chat settings
            },
            icon: const Icon(
              Icons.more_vert,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Chat messages area
          Expanded(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(0),
                    topRight: Radius.circular(0),
                  ),
                ),
                child: ListView.builder(
                  controller: _scrollController,
                  padding: EdgeInsets.all(isTablet ? 20.0 : 16.0),
                  itemCount: _messages.length + (_isTyping ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == _messages.length && _isTyping) {
                      return _buildTypingIndicator(isTablet);
                    }
                    return _buildMessageBubble(_messages[index], isTablet);
                  },
                ),
              ),
            ),
          ),

          // Message input area
          SlideTransition(
            position: _slideAnimation,
            child: Container(
              padding: EdgeInsets.all(isTablet ? 20.0 : 16.0),
              decoration: BoxDecoration(
                color: const Color(0xFF4A7C59),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // File attachment button
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () {
                        // TODO: Implement file attachment
                      },
                      icon: Icon(
                        Icons.attach_file,
                        color: Colors.white,
                        size: isTablet ? 24 : 20,
                      ),
                    ),
                  ),

                  SizedBox(width: isTablet ? 12 : 8),

                  // Message input field
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: TextField(
                        controller: _messageController,
                        decoration: InputDecoration(
                          hintText: 'Type your question here...',
                          hintStyle: TextStyle(
                            color: Colors.grey[500],
                            fontSize: isTablet ? 16 : 14,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: isTablet ? 20 : 16,
                            vertical: isTablet ? 16 : 12,
                          ),
                        ),
                        style: TextStyle(
                          fontSize: isTablet ? 16 : 14,
                        ),
                        maxLines: 3,
                        minLines: 1,
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                  ),

                  SizedBox(width: isTablet ? 12 : 8),

                  // Voice input button (if enabled)
                  if (_isVoiceEnabled)
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () {
                          // TODO: Implement voice input
                          HapticFeedback.lightImpact();
                        },
                        icon: Icon(
                          Icons.mic,
                          color: Colors.white,
                          size: isTablet ? 24 : 20,
                        ),
                      ),
                    ),

                  SizedBox(width: isTablet ? 8 : 4),

                  // Send button
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: _sendMessage,
                      icon: Icon(
                        Icons.send,
                        color: const Color(0xFF4A7C59),
                        size: isTablet ? 24 : 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Build individual message bubble
  Widget _buildMessageBubble(ChatMessage message, bool isTablet) {
    return Container(
      margin: EdgeInsets.only(
        bottom: isTablet ? 16 : 12,
        left: message.isUser ? (isTablet ? 60 : 40) : 0,
        right: message.isUser ? 0 : (isTablet ? 60 : 40),
      ),
      child: Row(
        mainAxisAlignment: message.isUser 
          ? MainAxisAlignment.end 
          : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // CoCo avatar (for AI messages)
          if (!message.isUser) ...[
            Container(
              width: isTablet ? 40 : 35,
              height: isTablet ? 40 : 35,
              decoration: BoxDecoration(
                color: const Color(0xFF4A7C59),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                Icons.smart_toy,
                color: Colors.white,
                size: isTablet ? 22 : 18,
              ),
            ),
            SizedBox(width: isTablet ? 12 : 8),
          ],

          // Message bubble
          Flexible(
            child: Container(
              padding: EdgeInsets.all(isTablet ? 16 : 12),
              decoration: BoxDecoration(
                color: message.isUser 
                  ? const Color(0xFF4A7C59)
                  : const Color(0xFF2E7D32),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(message.isUser ? 20 : 4),
                  bottomRight: Radius.circular(message.isUser ? 4 : 20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isTablet ? 16 : 14,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: isTablet ? 8 : 6),
                  Text(
                    _formatTime(message.timestamp),
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: isTablet ? 12 : 10,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Build typing indicator
  Widget _buildTypingIndicator(bool isTablet) {
    return Container(
      margin: EdgeInsets.only(
        bottom: isTablet ? 16 : 12,
        right: isTablet ? 60 : 40,
      ),
      child: Row(
        children: [
          // CoCo avatar
          Container(
            width: isTablet ? 40 : 35,
            height: isTablet ? 40 : 35,
            decoration: BoxDecoration(
              color: const Color(0xFF4A7C59),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              Icons.smart_toy,
              color: Colors.white,
              size: isTablet ? 22 : 18,
            ),
          ),
          SizedBox(width: isTablet ? 12 : 8),

          // Typing animation
          Container(
            padding: EdgeInsets.all(isTablet ? 16 : 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomRight: Radius.circular(20),
                bottomLeft: Radius.circular(4),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'CoCo is typing',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: isTablet ? 14 : 12,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                SizedBox(width: isTablet ? 8 : 6),
                SizedBox(
                  width: isTablet ? 20 : 16,
                  height: isTablet ? 20 : 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      const Color(0xFF4A7C59),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Format timestamp for display
  String _formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else {
      return '${timestamp.hour}:${timestamp.minute.toString().padLeft(2, '0')}';
    }
  }
}

/// Chat message model
class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}
