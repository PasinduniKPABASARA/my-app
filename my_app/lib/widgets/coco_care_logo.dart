import 'package:flutter/material.dart';

/// CocoCare App Logo Widget
/// A custom designed logo featuring coconut and care elements
class CocoCareLogo extends StatelessWidget {
  final double size;
  final bool showText;
  final Color? primaryColor;
  final Color? secondaryColor;

  const CocoCareLogo({
    super.key,
    this.size = 120,
    this.showText = true,
    this.primaryColor,
    this.secondaryColor,
  });

  @override
  Widget build(BuildContext context) {
    final Color primary = primaryColor ?? const Color(0xFF4A7C59);
    final Color secondary = secondaryColor ?? const Color(0xFF2E7D32);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Logo Icon
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [primary, secondary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: primary.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
                spreadRadius: 2,
              ),
            ],
          ),
          child: Stack(
            children: [
              // Background circle with subtle pattern
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Colors.white.withOpacity(0.1),
                      Colors.transparent,
                    ],
                    stops: const [0.3, 1.0],
                  ),
                ),
              ),

              // Main coconut icon
              Center(
                child: Icon(
                  Icons.eco,
                  size: size * 0.5,
                  color: Colors.white,
                ),
              ),

              // Care symbol (heart)
              Positioned(
                top: size * 0.15,
                right: size * 0.15,
                child: Container(
                  width: size * 0.25,
                  height: size * 0.25,
                  decoration: BoxDecoration(
                    color: Colors.red.shade400,
                    borderRadius: BorderRadius.circular(size * 0.125),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withOpacity(0.3),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.favorite,
                    size: size * 0.15,
                    color: Colors.white,
                  ),
                ),
              ),

              // Technology indicator (small circuit)
              Positioned(
                bottom: size * 0.15,
                left: size * 0.15,
                child: Container(
                  width: size * 0.2,
                  height: size * 0.2,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade400,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.3),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.memory,
                    size: size * 0.12,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),

        // App Name and Tagline
        if (showText) ...[
          SizedBox(height: size * 0.2),
          Text(
            'CoCo Care',
            style: TextStyle(
              fontSize: size * 0.25,
              fontWeight: FontWeight.bold,
              color: primary,
              letterSpacing: 2,
              shadows: [
                Shadow(
                  color: primary.withOpacity(0.3),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
          ),
          SizedBox(height: size * 0.05),
          Text(
            'Coconut Disease Detection',
            style: TextStyle(
              fontSize: size * 0.12,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
              letterSpacing: 1,
            ),
          ),
          SizedBox(height: size * 0.03),
          Text(
            'Your Smart AI Assistant',
            style: TextStyle(
              fontSize: size * 0.1,
              color: secondary,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ],
    );
  }
}

/// Animated CocoCare Logo
/// Features floating animation and pulsing effects
class AnimatedCocoCareLogo extends StatefulWidget {
  final double size;
  final bool showText;
  final Color? primaryColor;
  final Color? secondaryColor;

  const AnimatedCocoCareLogo({
    super.key,
    this.size = 120,
    this.showText = true,
    this.primaryColor,
    this.secondaryColor,
  });

  @override
  State<AnimatedCocoCareLogo> createState() => _AnimatedCocoCareLogoState();
}

class _AnimatedCocoCareLogoState extends State<AnimatedCocoCareLogo>
    with TickerProviderStateMixin {
  
  late AnimationController _floatController;
  late AnimationController _pulseController;
  late AnimationController _rotateController;
  
  late Animation<double> _floatAnimation;
  late Animation<double> _pulseAnimation;
  late Animation<double> _rotateAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    // Floating animation
    _floatController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    // Pulse animation
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    // Rotation animation for tech indicator
    _rotateController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    );

    _floatAnimation = Tween<double>(
      begin: -5.0,
      end: 5.0,
    ).animate(CurvedAnimation(
      parent: _floatController,
      curve: Curves.easeInOut,
    ));

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _rotateAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_rotateController);

    // Start animations
    _floatController.repeat(reverse: true);
    _pulseController.repeat(reverse: true);
    _rotateController.repeat();
  }

  @override
  void dispose() {
    _floatController.dispose();
    _pulseController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color primary = widget.primaryColor ?? const Color(0xFF4A7C59);
    final Color secondary = widget.secondaryColor ?? const Color(0xFF2E7D32);

    return AnimatedBuilder(
      animation: Listenable.merge([
        _floatAnimation,
        _pulseAnimation,
        _rotateAnimation,
      ]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value),
          child: Transform.scale(
            scale: _pulseAnimation.value,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo Icon
                Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [primary, secondary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: primary.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      // Background circle with subtle pattern
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              Colors.white.withOpacity(0.1),
                              Colors.transparent,
                            ],
                            stops: const [0.3, 1.0],
                          ),
                        ),
                      ),

                      // Main coconut icon
                      Center(
                        child: Icon(
                          Icons.eco,
                          size: widget.size * 0.5,
                          color: Colors.white,
                        ),
                      ),

                      // Care symbol (heart) with pulse
                      Positioned(
                        top: widget.size * 0.15,
                        right: widget.size * 0.15,
                        child: Transform.scale(
                          scale: _pulseAnimation.value,
                          child: Container(
                            width: widget.size * 0.25,
                            height: widget.size * 0.25,
                            decoration: BoxDecoration(
                              color: Colors.red.shade400,
                              borderRadius: BorderRadius.circular(widget.size * 0.125),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.red.withOpacity(0.3),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.favorite,
                              size: widget.size * 0.15,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      // Technology indicator with rotation
                      Positioned(
                        bottom: widget.size * 0.15,
                        left: widget.size * 0.15,
                        child: Transform.rotate(
                          angle: _rotateAnimation.value * 2 * 3.14159,
                          child: Container(
                            width: widget.size * 0.2,
                            height: widget.size * 0.2,
                            decoration: BoxDecoration(
                              color: Colors.blue.shade400,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.blue.withOpacity(0.3),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.memory,
                              size: widget.size * 0.12,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // App Name and Tagline
                if (widget.showText) ...[
                  SizedBox(height: widget.size * 0.2),
                  Text(
                    'CoCo Care',
                    style: TextStyle(
                      fontSize: widget.size * 0.25,
                      fontWeight: FontWeight.bold,
                      color: primary,
                      letterSpacing: 2,
                      shadows: [
                        Shadow(
                          color: primary.withOpacity(0.3),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: widget.size * 0.05),
                  Text(
                    'Coconut Disease Detection',
                    style: TextStyle(
                      fontSize: widget.size * 0.12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1,
                    ),
                  ),
                  SizedBox(height: widget.size * 0.03),
                  Text(
                    'Your Smart AI Assistant',
                    style: TextStyle(
                      fontSize: widget.size * 0.1,
                      color: secondary,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
