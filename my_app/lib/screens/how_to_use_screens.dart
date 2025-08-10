import 'package:flutter/material.dart';

/// How to Use Screen 1 - Text Interaction
/// First tutorial screen explaining text-based interactions
class HowToUseTextScreen extends StatefulWidget {
  const HowToUseTextScreen({super.key});

  @override
  State<HowToUseTextScreen> createState() => _HowToUseTextScreenState();
}

class _HowToUseTextScreenState extends State<HowToUseTextScreen>
    with TickerProviderStateMixin {
  
  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _pulseController;
  
  // Animations
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  /// Initialize animations for smooth UI transitions
  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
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

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    // Start animations
    _fadeController.forward();
    _slideController.forward();
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  /// Navigate to next tutorial screen
  void _navigateNext() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const HowToUseVoiceScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isTablet = screenSize.width > 600;

    return Scaffold(
      backgroundColor: const Color(0xFF4A7C59),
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
        title: Text(
          'How to Use',
          style: TextStyle(
            color: Colors.white,
            fontSize: isTablet ? 24 : 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(isTablet ? 32.0 : 24.0),
          child: Column(
            children: [
              // Header
              FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  'Text Interaction',
                  style: TextStyle(
                    fontSize: isTablet ? 36 : 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.0,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              SizedBox(height: isTablet ? 40 : 30),

              // Main content
              Expanded(
                child: SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Phone mockup with chat interface
                        Container(
                          width: isTablet ? 280 : 240,
                          height: isTablet ? 500 : 420,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Phone header
                              Container(
                                height: isTablet ? 80 : 70,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF4A7C59),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(30),
                                    topRight: Radius.circular(30),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    'CoCo Chat',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: isTablet ? 18 : 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),

                              // Chat messages
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.all(isTablet ? 16.0 : 12.0),
                                  child: Column(
                                    children: [
                                      // Bot message
                                      _buildChatBubble(
                                        'Hello! How can I help you with your coconut farming?',
                                        false,
                                        isTablet,
                                      ),
                                      SizedBox(height: isTablet ? 12 : 10),

                                      // User message
                                      _buildChatBubble(
                                        'My coconut leaves are turning yellow. What should I do?',
                                        true,
                                        isTablet,
                                      ),
                                      SizedBox(height: isTablet ? 12 : 10),

                                      // Bot response
                                      _buildChatBubble(
                                        'Yellow leaves could indicate nutrient deficiency or overwatering. Let me help you diagnose...',
                                        false,
                                        isTablet,
                                      ),

                                      const Spacer(),

                                      // Input field mockup
                                      ScaleTransition(
                                        scale: _pulseAnimation,
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: isTablet ? 16 : 12,
                                            vertical: isTablet ? 12 : 10,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.grey[100],
                                            borderRadius: BorderRadius.circular(20),
                                            border: Border.all(
                                              color: const Color(0xFF4A7C59),
                                              width: 2,
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  'Type your question here...',
                                                  style: TextStyle(
                                                    color: Colors.grey[500],
                                                    fontSize: isTablet ? 14 : 12,
                                                  ),
                                                ),
                                              ),
                                              Icon(
                                                Icons.send,
                                                color: const Color(0xFF4A7C59),
                                                size: isTablet ? 20 : 18,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: isTablet ? 40 : 30),

                        // Instructions
                        Container(
                          padding: EdgeInsets.all(isTablet ? 24.0 : 20.0),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              Icon(
                                Icons.lightbulb_outline,
                                color: Colors.white,
                                size: isTablet ? 32 : 28,
                              ),
                              SizedBox(height: isTablet ? 16 : 12),
                              Text(
                                'Simply type your agricultural questions and get instant expert advice from CoCo AI assistant.',
                                style: TextStyle(
                                  fontSize: isTablet ? 18 : 16,
                                  color: Colors.white,
                                  height: 1.5,
                                  fontWeight: FontWeight.w300,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Navigation buttons
              SlideTransition(
                position: _slideAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: isTablet ? 60 : 50,
                        child: ElevatedButton(
                          onPressed: _navigateNext,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF4A7C59),
                            elevation: 8,
                            shadowColor: Colors.black.withOpacity(0.3),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Next: Voice Commands',
                                style: TextStyle(
                                  fontSize: isTablet ? 18 : 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: isTablet ? 12 : 8),
                              Icon(
                                Icons.arrow_forward,
                                size: isTablet ? 20 : 18,
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: isTablet ? 16 : 12),

                      // Page indicator
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildPageIndicator(true, isTablet),
                          SizedBox(width: isTablet ? 12 : 8),
                          _buildPageIndicator(false, isTablet),
                          SizedBox(width: isTablet ? 12 : 8),
                          _buildPageIndicator(false, isTablet),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build chat bubble for mockup
  Widget _buildChatBubble(String text, bool isUser, bool isTablet) {
    return Row(
      mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        if (!isUser) ...[
          Container(
            width: isTablet ? 24 : 20,
            height: isTablet ? 24 : 20,
            decoration: const BoxDecoration(
              color: Color(0xFF4A7C59),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.smart_toy,
              color: Colors.white,
              size: isTablet ? 14 : 12,
            ),
          ),
          SizedBox(width: isTablet ? 8 : 6),
        ],
        Flexible(
          child: Container(
            padding: EdgeInsets.all(isTablet ? 12.0 : 10.0),
            decoration: BoxDecoration(
              color: isUser ? const Color(0xFF4A7C59) : Colors.grey[100],
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              text,
              style: TextStyle(
                color: isUser ? Colors.white : Colors.black87,
                fontSize: isTablet ? 12 : 10,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Build page indicator dots
  Widget _buildPageIndicator(bool isActive, bool isTablet) {
    return Container(
      width: isActive ? (isTablet ? 12 : 10) : (isTablet ? 8 : 6),
      height: isActive ? (isTablet ? 12 : 10) : (isTablet ? 8 : 6),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? Colors.white : Colors.white.withOpacity(0.4),
      ),
    );
  }
}

/// How to Use Screen 2 - Voice Commands
/// Second tutorial screen explaining voice interactions
class HowToUseVoiceScreen extends StatefulWidget {
  const HowToUseVoiceScreen({super.key});

  @override
  State<HowToUseVoiceScreen> createState() => _HowToUseVoiceScreenState();
}

class _HowToUseVoiceScreenState extends State<HowToUseVoiceScreen>
    with TickerProviderStateMixin {
  
  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _micController;
  
  // Animations
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _micAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  /// Initialize animations for smooth UI transitions
  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _micController = AnimationController(
      duration: const Duration(milliseconds: 1000),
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

    _micAnimation = Tween<double>(
      begin: 1.0,
      end: 1.3,
    ).animate(CurvedAnimation(
      parent: _micController,
      curve: Curves.easeInOut,
    ));

    // Start animations
    _fadeController.forward();
    _slideController.forward();
    _micController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _micController.dispose();
    super.dispose();
  }

  /// Navigate to next tutorial screen
  void _navigateNext() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const HowToUseDiseaseDetectionScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isTablet = screenSize.width > 600;

    return Scaffold(
      backgroundColor: const Color(0xFF4A7C59),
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
        title: Text(
          'How to Use',
          style: TextStyle(
            color: Colors.white,
            fontSize: isTablet ? 24 : 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(isTablet ? 32.0 : 24.0),
          child: Column(
            children: [
              // Header
              FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  'Voice Commands',
                  style: TextStyle(
                    fontSize: isTablet ? 36 : 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.0,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              SizedBox(height: isTablet ? 40 : 30),

              // Main content
              Expanded(
                child: SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Voice interaction illustration
                        ScaleTransition(
                          scale: _micAnimation,
                          child: Container(
                            width: isTablet ? 160 : 120,
                            height: isTablet ? 160 : 120,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.9),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.mic,
                              size: isTablet ? 80 : 60,
                              color: const Color(0xFF4A7C59),
                            ),
                          ),
                        ),

                        SizedBox(height: isTablet ? 40 : 30),

                        // Voice waves animation
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(5, (index) {
                            return AnimatedBuilder(
                              animation: _micController,
                              builder: (context, child) {
                                return Container(
                                  margin: EdgeInsets.symmetric(
                                    horizontal: isTablet ? 4 : 3,
                                  ),
                                  width: isTablet ? 6 : 4,
                                  height: (isTablet ? 40 : 30) * 
                                    (0.5 + 0.5 * _micAnimation.value),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.8),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                );
                              },
                            );
                          }),
                        ),

                        SizedBox(height: isTablet ? 40 : 30),

                        // Instructions
                        Container(
                          padding: EdgeInsets.all(isTablet ? 24.0 : 20.0),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              Icon(
                                Icons.record_voice_over,
                                color: Colors.white,
                                size: isTablet ? 32 : 28,
                              ),
                              SizedBox(height: isTablet ? 16 : 12),
                              Text(
                                'Speak your questions naturally and CoCo will understand and respond with voice and text.',
                                style: TextStyle(
                                  fontSize: isTablet ? 18 : 16,
                                  color: Colors.white,
                                  height: 1.5,
                                  fontWeight: FontWeight.w300,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: isTablet ? 20 : 16),
                              
                              // Example commands
                              _buildExampleCommand(
                                '"Check my coconut trees for diseases"',
                                isTablet,
                              ),
                              SizedBox(height: isTablet ? 12 : 8),
                              _buildExampleCommand(
                                '"What fertilizer should I use?"',
                                isTablet,
                              ),
                              SizedBox(height: isTablet ? 12 : 8),
                              _buildExampleCommand(
                                '"How to prevent pest attacks?"',
                                isTablet,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Navigation buttons
              SlideTransition(
                position: _slideAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: isTablet ? 60 : 50,
                        child: ElevatedButton(
                          onPressed: _navigateNext,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF4A7C59),
                            elevation: 8,
                            shadowColor: Colors.black.withOpacity(0.3),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Next: Disease Detection',
                                style: TextStyle(
                                  fontSize: isTablet ? 18 : 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: isTablet ? 12 : 8),
                              Icon(
                                Icons.arrow_forward,
                                size: isTablet ? 20 : 18,
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: isTablet ? 16 : 12),

                      // Page indicator
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildPageIndicator(false, isTablet),
                          SizedBox(width: isTablet ? 12 : 8),
                          _buildPageIndicator(true, isTablet),
                          SizedBox(width: isTablet ? 12 : 8),
                          _buildPageIndicator(false, isTablet),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build example command widget
  Widget _buildExampleCommand(String command, bool isTablet) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 16 : 12,
        vertical: isTablet ? 10 : 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.mic,
            color: Colors.white.withOpacity(0.8),
            size: isTablet ? 20 : 16,
          ),
          SizedBox(width: isTablet ? 12 : 8),
          Expanded(
            child: Text(
              command,
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: isTablet ? 14 : 12,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Build page indicator dots
  Widget _buildPageIndicator(bool isActive, bool isTablet) {
    return Container(
      width: isActive ? (isTablet ? 12 : 10) : (isTablet ? 8 : 6),
      height: isActive ? (isTablet ? 12 : 10) : (isTablet ? 8 : 6),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? Colors.white : Colors.white.withOpacity(0.4),
      ),
    );
  }
}

/// How to Use Screen 3 - Disease Detection
/// Third tutorial screen explaining disease detection process
class HowToUseDiseaseDetectionScreen extends StatefulWidget {
  const HowToUseDiseaseDetectionScreen({super.key});

  @override
  State<HowToUseDiseaseDetectionScreen> createState() => _HowToUseDiseaseDetectionScreenState();
}

class _HowToUseDiseaseDetectionScreenState extends State<HowToUseDiseaseDetectionScreen>
    with TickerProviderStateMixin {
  
  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scanController;
  
  // Animations
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scanAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  /// Initialize animations for smooth UI transitions
  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scanController = AnimationController(
      duration: const Duration(milliseconds: 2000),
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

    _scanAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_scanController);

    // Start animations
    _fadeController.forward();
    _slideController.forward();
    _scanController.repeat();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scanController.dispose();
    super.dispose();
  }

  /// Complete tutorial and return to main app
  void _completeTutorial() {
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isTablet = screenSize.width > 600;

    return Scaffold(
      backgroundColor: const Color(0xFF4A7C59),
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
        title: Text(
          'How to Use',
          style: TextStyle(
            color: Colors.white,
            fontSize: isTablet ? 24 : 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(isTablet ? 32.0 : 24.0),
          child: Column(
            children: [
              // Header
              FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  'Disease Detection',
                  style: TextStyle(
                    fontSize: isTablet ? 36 : 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.0,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              SizedBox(height: isTablet ? 40 : 30),

              // Main content
              Expanded(
                child: SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Leaf scanning illustration
                        Container(
                          width: isTablet ? 240 : 200,
                          height: isTablet ? 300 : 250,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 2,
                            ),
                          ),
                          child: Stack(
                            children: [
                              // Leaf image placeholder
                              Center(
                                child: Icon(
                                  Icons.eco,
                                  size: isTablet ? 120 : 100,
                                  color: Colors.white.withOpacity(0.6),
                                ),
                              ),

                              // Scanning line animation
                              AnimatedBuilder(
                                animation: _scanAnimation,
                                builder: (context, child) {
                                  return Positioned(
                                    top: (isTablet ? 280 : 230) * _scanAnimation.value,
                                    left: 20,
                                    right: 20,
                                    child: Container(
                                      height: 3,
                                      decoration: BoxDecoration(
                                        color: Colors.greenAccent,
                                        borderRadius: BorderRadius.circular(2),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.greenAccent.withOpacity(0.5),
                                            blurRadius: 8,
                                            spreadRadius: 2,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: isTablet ? 40 : 30),

                        // Instructions steps
                        Container(
                          padding: EdgeInsets.all(isTablet ? 24.0 : 20.0),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              Icon(
                                Icons.camera_enhance,
                                color: Colors.white,
                                size: isTablet ? 32 : 28,
                              ),
                              SizedBox(height: isTablet ? 16 : 12),
                              Text(
                                'Follow these simple steps:',
                                style: TextStyle(
                                  fontSize: isTablet ? 20 : 18,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: isTablet ? 20 : 16),
                              
                              // Step by step instructions
                              _buildStep(
                                '1',
                                'Focus on affected areas',
                                'Point your camera at diseased or suspicious leaf areas',
                                isTablet,
                              ),
                              SizedBox(height: isTablet ? 16 : 12),
                              _buildStep(
                                '2',
                                'Get accurate diagnosis',
                                'Our AI will analyze and identify the disease instantly',
                                isTablet,
                              ),
                              SizedBox(height: isTablet ? 16 : 12),
                              _buildStep(
                                '3',
                                'Receive treatment advice',
                                'Get tailored recommendations for effective treatment',
                                isTablet,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Navigation buttons
              SlideTransition(
                position: _slideAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: isTablet ? 60 : 50,
                        child: ElevatedButton(
                          onPressed: _completeTutorial,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF4A7C59),
                            elevation: 8,
                            shadowColor: Colors.black.withOpacity(0.3),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Got it! Start Using',
                                style: TextStyle(
                                  fontSize: isTablet ? 18 : 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: isTablet ? 12 : 8),
                              Icon(
                                Icons.check_circle,
                                size: isTablet ? 20 : 18,
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: isTablet ? 16 : 12),

                      // Page indicator
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildPageIndicator(false, isTablet),
                          SizedBox(width: isTablet ? 12 : 8),
                          _buildPageIndicator(false, isTablet),
                          SizedBox(width: isTablet ? 12 : 8),
                          _buildPageIndicator(true, isTablet),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build instruction step widget
  Widget _buildStep(String number, String title, String description, bool isTablet) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: isTablet ? 32 : 28,
          height: isTablet ? 32 : 28,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              number,
              style: TextStyle(
                color: const Color(0xFF4A7C59),
                fontSize: isTablet ? 16 : 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        SizedBox(width: isTablet ? 16 : 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isTablet ? 16 : 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: isTablet ? 4 : 2),
              Text(
                description,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: isTablet ? 14 : 12,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Build page indicator dots
  Widget _buildPageIndicator(bool isActive, bool isTablet) {
    return Container(
      width: isActive ? (isTablet ? 12 : 10) : (isTablet ? 8 : 6),
      height: isActive ? (isTablet ? 12 : 10) : (isTablet ? 8 : 6),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? Colors.white : Colors.white.withOpacity(0.4),
      ),
    );
  }
}
