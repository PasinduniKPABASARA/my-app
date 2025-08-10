import 'package:flutter/material.dart';
import 'farmer_register_screen.dart';
import 'crop_advisor_register_screen.dart';
import 'phone_login_screen.dart';

/// Welcome Login Screen - Role selection for login/registration
/// Users can choose to login as Farmer or Crop Adviser
/// Also provides option for phone number login
class WelcomeLoginScreen extends StatefulWidget {
  const WelcomeLoginScreen({super.key});

  @override
  State<WelcomeLoginScreen> createState() => _WelcomeLoginScreenState();
}

class _WelcomeLoginScreenState extends State<WelcomeLoginScreen>
    with TickerProviderStateMixin {
  
  // Animation controllers for smooth UI transitions
  late AnimationController _slideController;
  late AnimationController _fadeController;
  
  // Animations
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  /// Initialize all animations for the screen
  void _initializeAnimations() {
    // Slide animation controller
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Fade animation controller
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    // Slide animation for content
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    // Fade animation for elements
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    ));

    // Start animations
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  /// Navigate to Farmer registration screen
  void _navigateToFarmerRegister() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const FarmerRegisterScreen(),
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

  /// Navigate to Crop Adviser registration screen
  void _navigateToCropAdviserRegister() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const CropAdvisorRegisterScreen(),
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

  /// Navigate to phone login screen
  void _navigateToPhoneLogin() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const PhoneLoginScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for responsive design
    final screenSize = MediaQuery.of(context).size;
    final isTablet = screenSize.width > 600;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Color(0xFF4A7C59),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? 60.0 : 24.0,
            vertical: 20.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Header Section
              FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  children: [
                    // App logo/icon placeholder
                    Container(
                      width: isTablet ? 120 : 100,
                      height: isTablet ? 120 : 100,
                      decoration: BoxDecoration(
                        color: const Color(0xFF4A7C59).withOpacity(0.1),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF4A7C59).withOpacity(0.3),
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.person_outline,
                        size: isTablet ? 60 : 50,
                        color: const Color(0xFF4A7C59),
                      ),
                    ),

                    SizedBox(height: isTablet ? 30 : 24),

                    // Welcome title
                    Text(
                      'Welcome!',
                      style: TextStyle(
                        fontSize: isTablet ? 36 : 32,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF2E7D32),
                      ),
                    ),

                    SizedBox(height: isTablet ? 12 : 8),

                    // Subtitle
                    Text(
                      'Choose how you\'d like to get started',
                      style: TextStyle(
                        fontSize: isTablet ? 18 : 16,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              SizedBox(height: isTablet ? 50 : 40),

              // Login Options Section
              SlideTransition(
                position: _slideAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    children: [
                      // Login as Farmer Button
                      _buildLoginButton(
                        label: 'Login as Farmer',
                        icon: Icons.agriculture,
                        onPressed: _navigateToFarmerRegister,
                        isTablet: isTablet,
                      ),

                      SizedBox(height: isTablet ? 20 : 16),

                      // Login as Crop Adviser Button
                      _buildLoginButton(
                        label: 'Login as Crop Adviser',
                        icon: Icons.person_outline,
                        onPressed: _navigateToCropAdviserRegister,
                        isTablet: isTablet,
                      ),

                      SizedBox(height: isTablet ? 40 : 32),

                      // Divider with "OR" text
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: Colors.grey[400],
                              thickness: 1,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              'OR',
                              style: TextStyle(
                                fontSize: isTablet ? 16 : 14,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: Colors.grey[400],
                              thickness: 1,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: isTablet ? 32 : 24),

                      // Alternative login option
                      _buildAlternativeLoginButton(
                        label: 'Continue with Phone Number',
                        icon: Icons.phone,
                        onPressed: _navigateToPhoneLogin,
                        isTablet: isTablet,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: isTablet ? 40 : 32),

              // Footer text
              FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  'By continuing, you agree to our Terms of Service\nand Privacy Policy',
                  style: TextStyle(
                    fontSize: isTablet ? 14 : 12,
                    color: Colors.grey[500],
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds a primary login button widget
  Widget _buildLoginButton({
    required String label,
    required IconData icon,
    required VoidCallback onPressed,
    required bool isTablet,
  }) {
    return SizedBox(
      width: double.infinity,
      height: isTablet ? 60 : 50,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(
          icon,
          size: isTablet ? 24 : 20,
        ),
        label: Text(
          label,
          style: TextStyle(
            fontSize: isTablet ? 18 : 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF4A7C59),
          foregroundColor: Colors.white,
          elevation: 4,
          shadowColor: const Color(0xFF4A7C59).withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  /// Builds an alternative login button widget
  Widget _buildAlternativeLoginButton({
    required String label,
    required IconData icon,
    required VoidCallback onPressed,
    required bool isTablet,
  }) {
    return SizedBox(
      width: double.infinity,
      height: isTablet ? 60 : 50,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(
          icon,
          size: isTablet ? 24 : 20,
        ),
        label: Text(
          label,
          style: TextStyle(
            fontSize: isTablet ? 18 : 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF4A7C59),
          side: const BorderSide(
            color: Color(0xFF4A7C59),
            width: 2,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
