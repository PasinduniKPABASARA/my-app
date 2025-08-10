import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'crop_advisor_register_password_screen.dart';

/// Crop Advisor Registration Screen - First part of advisor registration
/// Collects basic information: Full Name, Phone Number, Location, Experience Area, Experience Level
class CropAdvisorRegisterScreen extends StatefulWidget {
  const CropAdvisorRegisterScreen({super.key});

  @override
  State<CropAdvisorRegisterScreen> createState() => _CropAdvisorRegisterScreenState();
}

class _CropAdvisorRegisterScreenState extends State<CropAdvisorRegisterScreen>
    with TickerProviderStateMixin {
  
  // Form key for validation
  final _formKey = GlobalKey<FormState>();
  
  // Text controllers for form fields
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _locationController = TextEditingController();
  final _experienceAreaController = TextEditingController();
  final _experienceLevelController = TextEditingController();
  
  // Animation controllers
  late AnimationController _slideController;
  late AnimationController _fadeController;
  
  // Animations
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  
  // Form state
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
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

    // Start animations
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    // Dispose controllers to prevent memory leaks
    _fullNameController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _experienceAreaController.dispose();
    _experienceLevelController.dispose();
    _slideController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  /// Validates and proceeds to next step
  void _proceedToNext() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simulate API call or data processing
      Future.delayed(const Duration(milliseconds: 1000), () {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });

          // Navigate to password setup screen with collected data
          Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  CropAdvisorRegisterPasswordScreen(
                fullName: _fullNameController.text.trim(),
                phoneNumber: _phoneController.text.trim(),
                location: _locationController.text.trim(),
                experienceArea: _experienceAreaController.text.trim(),
                experienceLevel: _experienceLevelController.text.trim(),
              ),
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
      });
    }
  }

  /// Validates full name field
  String? _validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your full name';
    }
    if (value.trim().length < 2) {
      return 'Name must be at least 2 characters';
    }
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value.trim())) {
      return 'Name can only contain letters and spaces';
    }
    return null;
  }

  /// Validates phone number field
  String? _validatePhoneNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your phone number';
    }
    if (value.trim().length != 10) {
      return 'Phone number must be 10 digits';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value.trim())) {
      return 'Phone number can only contain digits';
    }
    return null;
  }

  /// Validates location field
  String? _validateLocation(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your location';
    }
    if (value.trim().length < 2) {
      return 'Location must be at least 2 characters';
    }
    return null;
  }

  /// Validates experience area field
  String? _validateExperienceArea(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your area of expertise';
    }
    if (value.trim().length < 2) {
      return 'Experience area must be at least 2 characters';
    }
    return null;
  }

  /// Validates experience level field
  String? _validateExperienceLevel(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your experience level';
    }
    final years = int.tryParse(value.trim());
    if (years == null || years < 0 || years > 50) {
      return 'Please enter valid years of experience (0-50)';
    }
    return null;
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
          'Crop Advisor Register',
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
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Registration icon
                      Container(
                        width: isTablet ? 100 : 80,
                        height: isTablet ? 100 : 80,
                        decoration: BoxDecoration(
                          color: const Color(0xFF4A7C59).withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.psychology, // Brain/expertise icon
                          size: isTablet ? 50 : 40,
                          color: const Color(0xFF4A7C59),
                        ),
                      ),

                      SizedBox(height: isTablet ? 24 : 20),

                      // Title
                      Text(
                        'Register',
                        style: TextStyle(
                          fontSize: isTablet ? 32 : 28,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF2E7D32),
                        ),
                      ),

                      SizedBox(height: isTablet ? 12 : 8),

                      // Subtitle
                      Text(
                        'Create your crop advisor account to help farmers',
                        style: TextStyle(
                          fontSize: isTablet ? 16 : 14,
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: isTablet ? 40 : 32),

                // Form Fields Section
                SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Full Name Field
                        _buildTextFormField(
                          controller: _fullNameController,
                          label: 'Full Name',
                          hint: 'Enter your full name',
                          icon: Icons.person,
                          validator: _validateFullName,
                          textInputAction: TextInputAction.next,
                          isTablet: isTablet,
                        ),

                        SizedBox(height: isTablet ? 20 : 16),

                        // Phone Number Field
                        _buildTextFormField(
                          controller: _phoneController,
                          label: 'Phone Number',
                          hint: 'Enter your phone number',
                          icon: Icons.phone,
                          validator: _validatePhoneNumber,
                          keyboardType: TextInputType.phone,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(10),
                          ],
                          textInputAction: TextInputAction.next,
                          isTablet: isTablet,
                        ),

                        SizedBox(height: isTablet ? 20 : 16),

                        // Location Field
                        _buildTextFormField(
                          controller: _locationController,
                          label: 'Location',
                          hint: 'Enter your location/district',
                          icon: Icons.location_on,
                          validator: _validateLocation,
                          textInputAction: TextInputAction.next,
                          isTablet: isTablet,
                        ),

                        SizedBox(height: isTablet ? 20 : 16),

                        // Experience Area Field
                        _buildTextFormField(
                          controller: _experienceAreaController,
                          label: 'Experience Area',
                          hint: 'e.g., Coconut farming, Plant pathology',
                          icon: Icons.work,
                          validator: _validateExperienceArea,
                          textInputAction: TextInputAction.next,
                          isTablet: isTablet,
                        ),

                        SizedBox(height: isTablet ? 20 : 16),

                        // Experience Level Field
                        _buildTextFormField(
                          controller: _experienceLevelController,
                          label: 'Experience Level',
                          hint: 'Years of experience',
                          icon: Icons.timeline,
                          validator: _validateExperienceLevel,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(2),
                          ],
                          textInputAction: TextInputAction.done,
                          isTablet: isTablet,
                        ),

                        SizedBox(height: isTablet ? 40 : 32),

                        // Next Button
                        SizedBox(
                          width: double.infinity,
                          height: isTablet ? 60 : 50,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _proceedToNext,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF4A7C59),
                              foregroundColor: Colors.white,
                              elevation: 4,
                              shadowColor: const Color(0xFF4A7C59).withOpacity(0.3),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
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
                                : Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Next',
                                        style: TextStyle(
                                          fontSize: isTablet ? 18 : 16,
                                          fontWeight: FontWeight.w600,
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
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Builds a reusable text form field widget
  Widget _buildTextFormField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    TextInputAction? textInputAction,
    required bool isTablet,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTablet ? 16 : 14,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF2E7D32),
          ),
        ),
        SizedBox(height: isTablet ? 8 : 6),
        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          textInputAction: textInputAction,
          style: TextStyle(
            fontSize: isTablet ? 16 : 14,
          ),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(
              icon,
              color: const Color(0xFF4A7C59),
              size: isTablet ? 24 : 20,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF4A7C59), width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: isTablet ? 16 : 12,
              vertical: isTablet ? 16 : 14,
            ),
            fillColor: Colors.white,
            filled: true,
          ),
        ),
      ],
    );
  }
}
