import 'dart:math';
import 'package:flutter/material.dart';
import '../../routes/app_routes.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;
  late Animation<double> _buttonScale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _slideAnimation =
        Tween<double>(begin: 40, end: 0).animate(_fadeAnimation);

    _buttonScale =
        Tween<double>(begin: 0.8, end: 1).animate(_fadeAnimation);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Floating background balls (UPDATED COLORS)
  Widget _floatingBall(
      double size, double top, double left, double move, Color color) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, child) {
        return Positioned(
          top: top + sin(_controller.value * 2 * pi) * move,
          left: left + cos(_controller.value * 2 * pi) * move / 2,
          child: Container(
            height: size,
            width: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.15),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          /// Background
          Container(color: const Color(0xFFF8FAFC)),

          /// Floating particles (MULTI COLOR)
          _floatingBall(120, 120, 30, 20, const Color(0xFF8B5CF6)), // purple
          _floatingBall(80, 420, 300, 18, const Color(0xFFF472B6)), // pink
          _floatingBall(60, 250, 80, 15, const Color(0xFFFB923C)), // orange
          _floatingBall(100, 600, 220, 22, const Color(0xFFFB7185)), // red

          /// Main content
          Padding(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Transform.translate(
                  offset: Offset(0, _slideAnimation.value),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      /// Icon with glow
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF8B5CF6).withOpacity(0.35),
                              blurRadius: 40,
                              spreadRadius: 6,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.auto_awesome,
                          size: 80,
                          color: Color(0xFF8B5CF6),
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// Title
                      const Text(
                        'Inside QuoteSpark',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),

                      const SizedBox(height: 16),

                      /// Description
                      const Text(
                        'Daily inspiration, personal reflections, and emotional growth.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF6B7280),
                        ),
                      ),

                      const SizedBox(height: 40),

                      /// Button animation
                      ScaleTransition(
                        scale: _buttonScale,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF8B5CF6),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 40, vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            elevation: 6,
                          ),
                          onPressed: () {
                            Navigator.pushNamed(context, AppRoutes.name);
                          },
                          child: const Text(
                            'Next',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}