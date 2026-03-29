import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dashboard_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  final AudioPlayer _player = AudioPlayer();

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _controller.repeat(reverse: true);

    _playSound();

    /// 🔥 MAIN LOGIC
    _checkAppState();
  }

  /// 🔥 AUTO FLOW DECIDER
  Future<void> _checkAppState() async {
    final prefs = await SharedPreferences.getInstance();

    final isNameEntered = prefs.getBool('isNameEntered') ?? false;
    final isTopicsSelected = prefs.getBool('isTopicsSelected') ?? false;
    final userId = prefs.getString('userId');

    await Future.delayed(const Duration(seconds: 5)); // keep splash timing

    if (!mounted) return;

    /// 🟢 First time → go to Name Screen
    if (!isNameEntered) {
      Navigator.pushReplacementNamed(context, '/welcome');
    }

    /// 🟡 Name entered but topics NOT selected
    else if (isNameEntered && !isTopicsSelected) {
      Navigator.pushNamed(
        context,
        '/personalize',
        arguments: userId,
      );
    }

    /// 🔵 Fully completed → go to Dashboard
    else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => DashboardScreen(userId: userId!),
        ),
      );
    }
  }

  void _playSound() async {
    if (!kIsWeb) {
      await _player.play(AssetSource('sounds/intro_sound.mp3'));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _player.dispose();
    super.dispose();
  }

  /// FLOATING BALLS
  Widget _buildFloatingBall(
      double size,
      double top,
      double left,
      double movement,
      double opacity,
      Color color,
      ) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, child) {
        return Positioned(
          top: top + sin(_controller.value * 2 * pi) * movement,
          left: left + cos(_controller.value * 2 * pi) * movement / 2,
          child: Opacity(
            opacity: opacity,
            child: Container(
              height: size,
              width: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withOpacity(0.25),
              ),
            ),
          ),
        );
      },
    );
  }

  /// CENTER BALL
  Widget _centerExpandingBall() {
    return TweenAnimationBuilder(
      duration: const Duration(seconds: 3),
      tween: Tween<double>(begin: 1, end: 0),
      curve: Curves.easeOut,
      builder: (context, double value, child) {
        double size = 350 * value;
        double opacity = value;

        return Positioned(
          top: 250 - (1 - value) * 300,
          left: MediaQuery.of(context).size.width / 2 - size / 2 + (1 - value) * 200,
          child: Opacity(
            opacity: opacity * 0.5,
            child: Container(
              height: size,
              width: size,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF8B5CF6),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color(0xFFF8FAFC),
        child: Stack(
          children: [

            _centerExpandingBall(),

            _buildFloatingBall(120, 100, 30, 30, 0.25, const Color(0xFF8B5CF6)),
            _buildFloatingBall(80, 420, 300, 25, 0.20, const Color(0xFFF472B6)),
            _buildFloatingBall(60, 250, 70, 20, 0.18, const Color(0xFFFB923C)),
            _buildFloatingBall(100, 550, 220, 30, 0.22, const Color(0xFFFB7185)),
            _buildFloatingBall(70, 160, 260, 20, 0.20, const Color(0xFF8B5CF6)),
            _buildFloatingBall(50, 600, 80, 18, 0.15, const Color(0xFFF472B6)),

            Center(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Container(
                      height: 130,
                      width: 130,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: const DecorationImage(
                          image: AssetImage('assets/images/QuoteSpark logo.png'),
                          fit: BoxFit.cover,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF8B5CF6).withOpacity(0.35),
                            blurRadius: 40,
                            spreadRadius: 6,
                          ),
                        ],
                        border: Border.all(
                          color: const Color(0xFF8B5CF6),
                          width: 2,
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      "QuoteSpark",
                      style: TextStyle(
                        color: Color(0xFF1F2937),
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Remember who you are",
                      style: TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}