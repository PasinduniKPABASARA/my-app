import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../screens/new_home_page_screen.dart';

/// OTP Verification Screen - Verify phone number with OTP
/// Users enter the 6-digit OTP code received on their phone
class OTPVerificationScreen extends StatefulWidget {
  final String phoneNumber;

  const OTPVerificationScreen({
    super.key,
    required this.phoneNumber,
  });

  @override
  State<OTPVerificationScreen> createState() => _OTPVerificationScreenState();
}

class _OTPVerificationScreenState extends State<OTPVerificationScreen>
    with TickerProviderStateMixin {
  
  // Text controllers for OTP input fields
  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  
  // Focus nodes for OTP input fields
  final List<FocusNode> _focusNodes = List.generate(
    6,
    (index) => FocusNode(),
  );
  
  // Animation controllers
  late AnimationController _slideController;
  late AnimationController _fadeController;
  late AnimationController _shakeController;
  
  // Animations
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _shakeAnimation;
  
  // Form state
  bool _isLoading = false;
  bool _isResending = false;
  String _errorMessage = '';
  int _resendCooldown = 0;
  late String _formattedPhoneNumber;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _formatPhoneNumber();
    _startResendCooldown();
  }

  /// Initialize animations for smooth UI transitions
  void _initializeAnimations() {
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    ));

    _shakeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _shakeController,
      curve: Curves.elasticIn,
    ));

    // Start animations
    _fadeController.forward();
    _slideController.forward();
  }

  /// Format phone number for display
  void _formatPhoneNumber() {
    _formattedPhoneNumber = '+94 ${widget.phoneNumber}';
  }

  /// Start countdown for resend button
  void _startResendCooldown() {
    setState(() {
      _resendCooldown = 60; // 60 seconds cooldown
    });

    // Start countdown timer
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        setState(() {
          _resendCooldown--;
        });
        return _resendCooldown > 0;
      }
      return false;
    });
  }

  @override
  void dispose() {
    // Dispose controllers to prevent memory leaks
    for (final controller in _otpControllers) {
      controller.dispose();
    }
    for (final focusNode in _focusNodes) {
      focusNode.dispose();
    }
    _slideController.dispose();
    _fadeController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  /// Handle OTP input change
  void _onOtpChanged(String value, int index) {
    setState(() {
      _errorMessage = '';
    });

    if (value.isNotEmpty) {
      // Move to next field if not the last one
      if (index < 5) {
        _focusNodes[index + 1].requestFocus();
      } else {
        // If it's the last field, remove focus
        _focusNodes[index].unfocus();
      }
    }

    // Check if all fields are filled
    if (_isOtpComplete()) {
      _verifyOtp();
    }
  }

  /// Handle backspace in OTP fields
  void _onOtpBackspace(int index) {
    if (_otpControllers[index].text.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  /// Check if OTP is complete
  bool _isOtpComplete() {
    return _otpControllers.every((controller) => controller.text.isNotEmpty);
  }

  /// Get entered OTP as string
  String _getEnteredOtp() {
    return _otpControllers.map((controller) => controller.text).join();
  }

  /// Verify the entered OTP
  void _verifyOtp() async {
    final otp = _getEnteredOtp();
    
    if (otp.length != 6) {
      _showError('Please enter complete 6-digit OTP');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    // Simulate OTP verification
    await Future.delayed(const Duration(milliseconds: 2000));

    if (mounted) {
      // Accept any 6-digit OTP for demo purposes
      String otpCode = otp.trim();
      if (otpCode.length == 6 && RegExp(r'^\d{6}$').hasMatch(otpCode)) {
        // Success - navigate to home screen
        Navigator.pushAndRemoveUntil(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                NewHomePageScreen(
              userName: widget.phoneNumber, // Use phone number as userName
              userRole: 'farmer', // Default role for phone login
            ),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
            transitionDuration: const Duration(milliseconds: 400),
          ),
          (route) => false,
        );
      } else {
        // Invalid OTP
        setState(() {
          _isLoading = false;
        });
        _showError('Please enter a valid 6-digit OTP.');
        _shakeOtpFields();
        _clearOtpFields();
      }
    }
  }

  /// Show error message and shake animation
  void _showError(String message) {
    setState(() {
      _errorMessage = message;
    });
    _shakeController.forward().then((_) {
      _shakeController.reset();
    });
  }

  /// Shake OTP input fields on error
  void _shakeOtpFields() {
    _shakeController.forward().then((_) {
      _shakeController.reset();
    });
  }

  /// Clear all OTP input fields
  void _clearOtpFields() {
    for (final controller in _otpControllers) {
      controller.clear();
    }
    _focusNodes[0].requestFocus();
  }

  /// Resend OTP code
  void _resendOtp() async {
    if (_resendCooldown > 0) return;

    setState(() {
      _isResending = true;
      _errorMessage = '';
    });

    // Simulate resending OTP
    await Future.delayed(const Duration(milliseconds: 1500));

    if (mounted) {
      setState(() {
        _isResending = false;
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('OTP resent to $_formattedPhoneNumber'),
          backgroundColor: const Color(0xFF4A7C59),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );

      // Restart cooldown
      _startResendCooldown();
    }
  }

  @override
  Widget build(BuildContext context) {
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
        title: const Text(
          'Enter OTP',
          style: TextStyle(
            color: Color(0xFF4A7C59),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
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
              SizedBox(height: isTablet ? 40 : 30),

              // Header Section
              FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  children: [
                    // OTP icon
                    Container(
                      width: isTablet ? 120 : 100,
                      height: isTablet ? 120 : 100,
                      decoration: BoxDecoration(
                        color: const Color(0xFF4A7C59).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.sms,
                        size: isTablet ? 60 : 50,
                        color: const Color(0xFF4A7C59),
                      ),
                    ),

                    SizedBox(height: isTablet ? 32 : 24),

                    // Title
                    Text(
                      'Enter OTP',
                      style: TextStyle(
                        fontSize: isTablet ? 36 : 32,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF2E7D32),
                      ),
                    ),

                    SizedBox(height: isTablet ? 16 : 12),

                    // Subtitle
                    Text(
                      'We sent a 6-digit verification code to',
                      style: TextStyle(
                        fontSize: isTablet ? 16 : 14,
                        color: Colors.grey[600],
                      ),
                    ),

                    SizedBox(height: isTablet ? 8 : 4),

                    // Phone number
                    Text(
                      _formattedPhoneNumber,
                      style: TextStyle(
                        fontSize: isTablet ? 18 : 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF4A7C59),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: isTablet ? 50 : 40),

              // OTP Input Section
              SlideTransition(
                position: _slideAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: AnimatedBuilder(
                    animation: _shakeAnimation,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(
                          _shakeAnimation.value * 10 * 
                          ((_shakeAnimation.value - 0.5).abs() > 0.25 ? 
                           (_shakeAnimation.value > 0.5 ? 1 : -1) : 0),
                          0,
                        ),
                        child: child,
                      );
                    },
                    child: Column(
                      children: [
                        // OTP Input Fields
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(6, (index) {
                            return _buildOtpField(index, isTablet);
                          }),
                        ),

                        SizedBox(height: isTablet ? 24 : 20),

                        // Error Message
                        if (_errorMessage.isNotEmpty)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: isTablet ? 16 : 12,
                              vertical: isTablet ? 12 : 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.red.shade200),
                            ),
                            child: Text(
                              _errorMessage,
                              style: TextStyle(
                                color: Colors.red.shade700,
                                fontSize: isTablet ? 14 : 12,
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),

                        SizedBox(height: isTablet ? 32 : 24),

                        // Login Button
                        SizedBox(
                          width: double.infinity,
                          height: isTablet ? 60 : 50,
                          child: ElevatedButton(
                            onPressed: _isLoading || !_isOtpComplete() ? null : _verifyOtp,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF4A7C59),
                              foregroundColor: Colors.white,
                              elevation: 4,
                              shadowColor: const Color(0xFF4A7C59).withOpacity(0.3),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: _isLoading
                                ? SizedBox(
                                    width: isTablet ? 24 : 20,
                                    height: isTablet ? 24 : 20,
                                    child: const CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                    ),
                                  )
                                : Text(
                                    'Login',
                                    style: TextStyle(
                                      fontSize: isTablet ? 20 : 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),

                        SizedBox(height: isTablet ? 24 : 20),

                        // Resend OTP Section
                        _buildResendSection(isTablet),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds individual OTP input field
  Widget _buildOtpField(int index, bool isTablet) {
    return Container(
      width: isTablet ? 60 : 50,
      height: isTablet ? 60 : 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _errorMessage.isNotEmpty 
              ? Colors.red.shade300
              : _otpControllers[index].text.isNotEmpty
                  ? const Color(0xFF4A7C59)
                  : Colors.grey.shade300,
          width: 2,
        ),
      ),
      child: TextFormField(
        controller: _otpControllers[index],
        focusNode: _focusNodes[index],
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(1),
        ],
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: isTablet ? 24 : 20,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF2E7D32),
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
        onChanged: (value) => _onOtpChanged(value, index),
        onTap: () {
          // Clear field on tap for easier editing
          _otpControllers[index].clear();
        },
        onEditingComplete: () {
          if (_otpControllers[index].text.isEmpty) {
            _onOtpBackspace(index);
          }
        },
      ),
    );
  }

  /// Builds resend OTP section
  Widget _buildResendSection(bool isTablet) {
    return Column(
      children: [
        Text(
          "Didn't receive the code?",
          style: TextStyle(
            fontSize: isTablet ? 16 : 14,
            color: Colors.grey[600],
          ),
        ),
        SizedBox(height: isTablet ? 8 : 4),
        if (_resendCooldown > 0)
          Text(
            'Resend in ${_resendCooldown}s',
            style: TextStyle(
              fontSize: isTablet ? 16 : 14,
              color: Colors.grey[500],
              fontWeight: FontWeight.w500,
            ),
          )
        else
          TextButton(
            onPressed: _isResending ? null : _resendOtp,
            child: _isResending
                ? SizedBox(
                    width: isTablet ? 20 : 16,
                    height: isTablet ? 20 : 16,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF4A7C59)),
                    ),
                  )
                : Text(
                    'Resend OTP',
                    style: TextStyle(
                      fontSize: isTablet ? 16 : 14,
                      color: const Color(0xFF4A7C59),
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
          ),
      ],
    );
  }
}
