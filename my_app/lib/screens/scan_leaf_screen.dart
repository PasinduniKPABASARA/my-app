import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'home_screen.dart';

/// Scan Leaf Screen
/// Main screen for scanning coconut leaves for disease detection
/// Provides camera and gallery options for image capture
class ScanLeafScreen extends StatefulWidget {
  final String userName;
  final String userRole;

  const ScanLeafScreen({
    super.key,
    required this.userName,
    required this.userRole,
  });

  @override
  State<ScanLeafScreen> createState() => _ScanLeafScreenState();
}

class _ScanLeafScreenState extends State<ScanLeafScreen>
    with TickerProviderStateMixin {
  
  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _bounceController;
  late AnimationController _rotationController;
  
  // Animations
  late Animation<double> _fadeAnimation;
  late Animation<double> _bounceAnimation;
  late Animation<double> _rotationAnimation;

  // Image picker instance
  final ImagePicker _picker = ImagePicker();
  
  // Selected image file
  File? _selectedImage;
  
  // Scanning state
  bool _isScanning = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  /// Initialize animations for smooth UI transitions
  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _rotationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    ));

    _bounceAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _bounceController,
      curve: Curves.elasticOut,
    ));

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_rotationController);

    // Start animations
    _fadeController.forward();
    _bounceController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _bounceController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  /// Pick image from camera
  Future<void> _pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
        preferredCameraDevice: CameraDevice.rear,
      );

      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
        });
        await _simulateScanning();
      }
    } catch (e) {
      _showErrorSnackBar('Error accessing camera: $e');
    }
  }

  /// Pick image from gallery
  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
        });
        await _simulateScanning();
      }
    } catch (e) {
      _showErrorSnackBar('Error accessing gallery: $e');
    }
  }

  /// Simulate scanning process with animation
  Future<void> _simulateScanning() async {
    setState(() {
      _isScanning = true;
    });

    _rotationController.repeat();

    // Simulate processing time
    await Future.delayed(const Duration(seconds: 3));

    _rotationController.stop();
    setState(() {
      _isScanning = false;
    });

    // Navigate to results or home screen
    _navigateToHome();
  }

  /// Navigate to home screen
  void _navigateToHome() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            HomeScreen(
          userName: widget.userName,
          userRole: widget.userRole,
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  /// Show error message
  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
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
          'Scan Leaf',
          style: TextStyle(
            color: Colors.white,
            fontSize: isTablet ? 24 : 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _navigateToHome,
            icon: const Icon(
              Icons.home,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(isTablet ? 32.0 : 24.0),
          child: Column(
            children: [
              // Header text
              FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  'Capture a clear image of the coconut leaf',
                  style: TextStyle(
                    fontSize: isTablet ? 22 : 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              SizedBox(height: isTablet ? 40 : 30),

              // Image preview container
              Expanded(
                flex: 3,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _bounceAnimation,
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 2,
                        ),
                      ),
                      child: _selectedImage == null
                          ? _buildPlaceholderContent(isTablet)
                          : _buildImageContent(isTablet),
                    ),
                  ),
                ),
              ),

              SizedBox(height: isTablet ? 40 : 30),

              // Action buttons
              Expanded(
                flex: 1,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    children: [
                      // Camera button
                      SizedBox(
                        width: double.infinity,
                        height: isTablet ? 60 : 50,
                        child: ElevatedButton.icon(
                          onPressed: _isScanning ? null : _pickImageFromCamera,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF4A7C59),
                            elevation: 8,
                            shadowColor: Colors.black.withOpacity(0.3),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          icon: Icon(
                            Icons.camera_alt,
                            size: isTablet ? 28 : 24,
                          ),
                          label: Text(
                            'Take Photo',
                            style: TextStyle(
                              fontSize: isTablet ? 20 : 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: isTablet ? 20 : 16),

                      // Gallery button
                      SizedBox(
                        width: double.infinity,
                        height: isTablet ? 60 : 50,
                        child: ElevatedButton.icon(
                          onPressed: _isScanning ? null : _pickImageFromGallery,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white.withOpacity(0.2),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            side: BorderSide(
                              color: Colors.white.withOpacity(0.5),
                              width: 2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          icon: Icon(
                            Icons.photo_library,
                            size: isTablet ? 28 : 24,
                          ),
                          label: Text(
                            'Choose from Gallery',
                            style: TextStyle(
                              fontSize: isTablet ? 20 : 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      // Skip button
                      if (!_isScanning) ...[
                        SizedBox(height: isTablet ? 16 : 12),
                        TextButton(
                          onPressed: _navigateToHome,
                          child: Text(
                            'Skip for now',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: isTablet ? 18 : 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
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

  /// Build placeholder content when no image is selected
  Widget _buildPlaceholderContent(bool isTablet) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.add_a_photo,
          size: isTablet ? 80 : 60,
          color: Colors.white.withOpacity(0.6),
        ),
        SizedBox(height: isTablet ? 20 : 16),
        Text(
          'No image selected',
          style: TextStyle(
            fontSize: isTablet ? 20 : 16,
            color: Colors.white.withOpacity(0.7),
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: isTablet ? 12 : 8),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: isTablet ? 40.0 : 30.0),
          child: Text(
            'Take a photo or choose from gallery to start scanning',
            style: TextStyle(
              fontSize: isTablet ? 16 : 14,
              color: Colors.white.withOpacity(0.5),
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  /// Build image content when image is selected
  Widget _buildImageContent(bool isTablet) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Image display
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Image.file(
            _selectedImage!,
            fit: BoxFit.cover,
          ),
        ),

        // Scanning overlay
        if (_isScanning)
          Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.7),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RotationTransition(
                  turns: _rotationAnimation,
                  child: Icon(
                    Icons.refresh,
                    size: isTablet ? 60 : 50,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: isTablet ? 20 : 16),
                Text(
                  'Scanning...',
                  style: TextStyle(
                    fontSize: isTablet ? 24 : 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: isTablet ? 12 : 8),
                Text(
                  'Analyzing the leaf for diseases',
                  style: TextStyle(
                    fontSize: isTablet ? 16 : 14,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),

        // Rescan button (top right)
        if (!_isScanning)
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: IconButton(
                onPressed: () {
                  setState(() {
                    _selectedImage = null;
                  });
                },
                icon: const Icon(
                  Icons.close,
                  color: Colors.white,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
