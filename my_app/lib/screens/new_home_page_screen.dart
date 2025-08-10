import 'package:flutter/material.dart';
import 'cocos_chat_screen.dart';
import '../main.dart';

/// Main Home Page Screen following the new UI mockup design
/// Features: CocoCare branding, navigation menu, and main content area
class NewHomePageScreen extends StatefulWidget {
  final String userName;
  final String userRole;

  const NewHomePageScreen({
    super.key,
    required this.userName,
    required this.userRole,
  });

  @override
  State<NewHomePageScreen> createState() => _NewHomePageScreenState();
}

class _NewHomePageScreenState extends State<NewHomePageScreen>
    with TickerProviderStateMixin {
  
  // Animation controllers
  late AnimationController _fadeController;
  
  // Animations
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  /// Initialize animations for smooth UI transitions
  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    ));

    // Start animations
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  /// Navigate to CoCo Chat
  void _navigateToChat() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CocosChatScreen(
          userName: widget.userName,
          userRole: widget.userRole,
        ),
      ),
    );
  }

  /// Navigate to Disease Detection
  void _navigateToDiseaseDetection() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const MyHomePage(),
      ),
    );
  }

  /// Show tutorial guide with app features like in the 3rd image
  void _showTutorialGuide() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => 
            TutorialGuideScreen(userName: widget.userName),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.ease;

          var tween = Tween(begin: begin, end: end).chain(
            CurveTween(curve: curve),
          );

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isTablet = screenSize.width > 600;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      drawer: _buildSidebar(isTablet),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4A7C59),
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Text(
          'Welcome ${widget.userName}',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () {
              // TODO: Implement notifications
            },
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Padding(
          padding: EdgeInsets.all(isTablet ? 24 : 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Banner
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(isTablet ? 24 : 20),
                decoration: BoxDecoration(
                  color: const Color(0xFF4A7C59),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome back,',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: isTablet ? 16 : 14,
                            ),
                          ),
                          Text(
                            widget.userName,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: isTablet ? 28 : 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: isTablet ? 8 : 4),
                          Text(
                            'Ready to detect coconut diseases?',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: isTablet ? 16 : 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.person,
                      color: Colors.white,
                      size: isTablet ? 48 : 40,
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: isTablet ? 24 : 20),
              
              // Quick Actions Header
              Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: isTablet ? 24 : 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              
              SizedBox(height: isTablet ? 16 : 12),
              
              // Quick Actions Grid
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: isTablet ? 20 : 16,
                  mainAxisSpacing: isTablet ? 20 : 16,
                  children: [
                    _buildActionCard(
                      title: 'Scan Leaf',
                      subtitle: 'Detect diseases',
                      icon: Icons.camera_alt,
                      color: const Color(0xFF4A7C59),
                      isTablet: isTablet,
                      onTap: _navigateToDiseaseDetection,
                    ),
                    _buildActionCard(
                      title: 'CoCo Chat',
                      subtitle: 'AI assistant',
                      icon: Icons.smart_toy,
                      color: const Color(0xFF4A7C59),
                      isTablet: isTablet,
                      onTap: _navigateToChat,
                    ),
                    _buildActionCard(
                      title: 'View History',
                      subtitle: 'Past scans',
                      icon: Icons.history,
                      color: const Color(0xFF4A7C59),
                      isTablet: isTablet,
                      onTap: () {
                        // TODO: Implement history
                      },
                    ),
                    _buildActionCard(
                      title: 'How to Use',
                      subtitle: 'Learn & Guide',
                      icon: Icons.help,
                      color: const Color(0xFF4A7C59),
                      isTablet: isTablet,
                      onTap: () {
                        _showTutorialGuide();
                      },
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: isTablet ? 20 : 16),
              
              // Tutorial Guide Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    _showTutorialGuide();
                  },
                  icon: Icon(
                    Icons.play_circle_outline,
                    color: const Color(0xFF4A7C59),
                    size: isTablet ? 24 : 20,
                  ),
                  label: Text(
                    'Start Tutorial Guide',
                    style: TextStyle(
                      color: const Color(0xFF4A7C59),
                      fontSize: isTablet ? 16 : 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      vertical: isTablet ? 16 : 12,
                      horizontal: isTablet ? 24 : 16,
                    ),
                    side: const BorderSide(color: Color(0xFF4A7C59)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      // Bottom Navigation Bar matching the 3rd image design
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 24 : 16,
              vertical: isTablet ? 16 : 12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildBottomNavItem(
                  icon: Icons.home,
                  label: 'Home',
                  isSelected: true,
                  onTap: () {},
                  isTablet: isTablet,
                ),
                _buildBottomNavItem(
                  icon: Icons.camera_alt,
                  label: 'Scan',
                  isSelected: false,
                  onTap: _navigateToDiseaseDetection,
                  isTablet: isTablet,
                ),
                _buildBottomNavItem(
                  icon: Icons.history,
                  label: 'History',
                  isSelected: false,
                  onTap: () {
                    // TODO: Implement history
                  },
                  isTablet: isTablet,
                ),
                _buildBottomNavItem(
                  icon: Icons.chat,
                  label: 'Chat',
                  isSelected: false,
                  onTap: _navigateToChat,
                  isTablet: isTablet,
                ),
                _buildBottomNavItem(
                  icon: Icons.person,
                  label: 'Profile',
                  isSelected: false,
                  onTap: () {
                    // TODO: Implement profile
                  },
                  isTablet: isTablet,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Build sidebar navigation drawer matching the mockup
  Widget _buildSidebar(bool isTablet) {
    return Drawer(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF9CCC9C), // Light green from mockup
              Color(0xFF4A7C59), // Darker green
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header with logo and title
              Container(
                padding: EdgeInsets.all(isTablet ? 24 : 20),
                child: Column(
                  children: [
                    // Logo circle
                    Container(
                      width: isTablet ? 80 : 70,
                      height: isTablet ? 80 : 70,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.eco,
                        color: const Color(0xFF4A7C59),
                        size: isTablet ? 40 : 35,
                      ),
                    ),
                    SizedBox(height: isTablet ? 16 : 12),
                    Text(
                      'CoCo Care',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: isTablet ? 28 : 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: isTablet ? 8 : 4),
                    Text(
                      'Your Smart Assistance',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: isTablet ? 16 : 14,
                      ),
                    ),
                  ],
                ),
              ),

              // Menu Items - Top Section
              Container(
                color: const Color(0xFF4A7C59),
                child: Column(
                  children: [
                    _buildMenuItem(
                      icon: Icons.smart_toy,
                      label: 'AI Chat',
                      onTap: () {
                        Navigator.pop(context);
                        _navigateToChat();
                      },
                      isTablet: isTablet,
                    ),
                    _buildMenuItem(
                      icon: Icons.wb_sunny_outlined,
                      label: 'Weather',
                      onTap: () {
                        Navigator.pop(context);
                        // TODO: Implement weather
                      },
                      isTablet: isTablet,
                    ),
                    _buildMenuItem(
                      icon: Icons.article_outlined,
                      label: 'Coconut News',
                      onTap: () {
                        Navigator.pop(context);
                        // TODO: Implement news
                      },
                      isTablet: isTablet,
                    ),
                    _buildMenuItem(
                      icon: Icons.groups_outlined,
                      label: 'Community',
                      onTap: () {
                        Navigator.pop(context);
                        // TODO: Implement community
                      },
                      isTablet: isTablet,
                    ),
                  ],
                ),
              ),

              // Spacer
              const Spacer(),

              // Menu Items - Bottom Section
              Container(
                color: const Color(0xFF4A7C59),
                child: Column(
                  children: [
                    _buildMenuItem(
                      icon: Icons.person_outline,
                      label: 'Profile',
                      onTap: () {
                        Navigator.pop(context);
                        // TODO: Implement profile
                      },
                      isTablet: isTablet,
                    ),
                    _buildMenuItem(
                      icon: Icons.help_outline,
                      label: 'Help',
                      onTap: () {
                        Navigator.pop(context);
                        // TODO: Add general app help content (not chat help)
                      },
                      isTablet: isTablet,
                    ),
                    _buildMenuItem(
                      icon: Icons.share_outlined,
                      label: 'Share with others',
                      onTap: () {
                        Navigator.pop(context);
                        // TODO: Implement share
                      },
                      isTablet: isTablet,
                    ),
                    _buildMenuItem(
                      icon: Icons.info_outline,
                      label: 'About',
                      onTap: () {
                        Navigator.pop(context);
                        // TODO: Implement about
                      },
                      isTablet: isTablet,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build menu item widget
  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required bool isTablet,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? 24 : 20,
            vertical: isTablet ? 16 : 14,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: Colors.white,
                size: isTablet ? 24 : 20,
              ),
              SizedBox(width: isTablet ? 16 : 12),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isTablet ? 16 : 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build action card widget
  Widget _buildActionCard({
    required String title,
    String? subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    required bool isTablet,
  }) {
    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: EdgeInsets.all(isTablet ? 20 : 16),
          decoration: BoxDecoration(
            color: Colors.green[50],
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.green[100]!),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: color,
                size: isTablet ? 40 : 32,
              ),
              SizedBox(height: isTablet ? 12 : 8),
              Text(
                title,
                style: TextStyle(
                  color: Colors.grey[800],
                  fontSize: isTablet ? 16 : 14,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              if (subtitle != null) ...[
                SizedBox(height: isTablet ? 4 : 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: isTablet ? 12 : 10,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Build bottom navigation item widget (matching 3rd image style)
  Widget _buildBottomNavItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isTablet,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: isTablet ? 8 : 6,
          horizontal: isTablet ? 12 : 8,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFF4A7C59) : Colors.grey[600],
              size: isTablet ? 24 : 20,
            ),
            SizedBox(height: isTablet ? 4 : 2),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? const Color(0xFF4A7C59) : Colors.grey[600],
                fontSize: isTablet ? 12 : 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tutorial Guide Screen displaying app features like the 3rd image
class TutorialGuideScreen extends StatefulWidget {
  final String userName;

  const TutorialGuideScreen({super.key, required this.userName});

  @override
  State<TutorialGuideScreen> createState() => _TutorialGuideScreenState();
}

class _TutorialGuideScreenState extends State<TutorialGuideScreen> {
  PageController pageController = PageController();
  int currentPage = 0;

  final List<TutorialPageData> tutorialPages = [
    TutorialPageData(
      title: 'Take a Photo',
      description: 'Receive instant identification and treatment suggestions',
      imagePlaceholder: Icons.camera_alt,
    ),
    TutorialPageData(
      title: 'Ask from Coco Assists',
      description: 'Receive personalize growing advice from a specialized chatbot',
      imagePlaceholder: Icons.smart_toy,
    ),
    TutorialPageData(
      title: 'Predict Problems',
      description: 'Receive alerts and apply preventive measures',
      imagePlaceholder: Icons.warning_outlined,
    ),
    TutorialPageData(
      title: 'Be part of a community',
      description: 'Exchange insights with colleagues and experts',
      imagePlaceholder: Icons.groups,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header with skip button
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, size: 28),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: Color(0xFF4A7C59),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Progress indicator
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              child: LinearProgressIndicator(
                value: (currentPage + 1) / tutorialPages.length,
                backgroundColor: Colors.grey[200],
                valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4A7C59)),
                minHeight: 4,
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Step indicator
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Text(
                    'Step ${currentPage + 1} of ${tutorialPages.length}',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Welcome Guide',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            
            // Tutorial pages
            Expanded(
              child: PageView.builder(
                controller: pageController,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemCount: tutorialPages.length,
                itemBuilder: (context, index) {
                  final page = tutorialPages[index];
                  return Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Enhanced image placeholder with gradient background
                        Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFF4A7C59).withOpacity(0.1),
                                const Color(0xFF6B9080).withOpacity(0.2),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF4A7C59).withOpacity(0.2),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Icon(
                            page.imagePlaceholder,
                            size: 70,
                            color: const Color(0xFF4A7C59),
                          ),
                        ),
                        
                        const SizedBox(height: 40),
                        
                        // Title with better typography
                        Text(
                          page.title,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                            letterSpacing: -0.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Description with better styling
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            page.description,
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey[600],
                              height: 1.5,
                              fontWeight: FontWeight.w400,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        
                        const SizedBox(height: 60),
                      ],
                    ),
                  );
                },
              ),
            ),
            
            // Enhanced bottom navigation
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Page indicators with animation
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(tutorialPages.length, (index) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: currentPage == index ? 32 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: currentPage == index 
                              ? const Color(0xFF4A7C59) 
                              : Colors.grey[300],
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Navigation buttons
                  Row(
                    children: [
                      // Previous button
                      if (currentPage > 0)
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color(0xFF4A7C59)),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Previous',
                              style: TextStyle(
                                color: Color(0xFF4A7C59),
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                      else
                        const Expanded(child: SizedBox()),
                      
                      if (currentPage > 0) const SizedBox(width: 16),
                      
                      // Next/Get Started button
                      Expanded(
                        flex: currentPage == 0 ? 1 : 1,
                        child: ElevatedButton(
                          onPressed: () {
                            if (currentPage < tutorialPages.length - 1) {
                              pageController.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            } else {
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF4A7C59),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 2,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                currentPage < tutorialPages.length - 1 
                                    ? 'Next' 
                                    : 'Get Started',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                currentPage < tutorialPages.length - 1 
                                    ? Icons.arrow_forward 
                                    : Icons.check_circle,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Data class for tutorial pages
class TutorialPageData {
  final String title;
  final String description;
  final IconData imagePlaceholder;

  TutorialPageData({
    required this.title,
    required this.description,
    required this.imagePlaceholder,
  });
}
