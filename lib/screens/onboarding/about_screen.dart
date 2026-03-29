import 'dart:math';
import 'package:flutter/material.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// 🔮 FLOATING BALL ANIMATION (same as onboarding)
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
              color: color.withOpacity(0.12),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: Stack(
        children: [

          /// 🌈 BACKGROUND
          Container(color: const Color(0xFFF8FAFC)),

          _floatingBall(120, 100, 20, 20, const Color(0xFF8B5CF6)),
          _floatingBall(80, 420, 300, 18, const Color(0xFFF472B6)),
          _floatingBall(60, 250, 80, 15, const Color(0xFFFB923C)),
          _floatingBall(100, 600, 220, 22, const Color(0xFFFB7185)),

          /// 🔥 CONTENT
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// 🔙 HEADER
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                            )
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back_ios_new,
                              color: Color(0xFF1F2937)),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),

                      const SizedBox(width: 15),

                      const Text(
                        "About",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  /// 🧠 LOGO + NAME
                  Center(
                    child: Column(
                      children: [
                        Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            color: const Color(0xFF8B5CF6).withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.auto_awesome,
                            size: 40,
                            color: Color(0xFF8B5CF6),
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          "QuoteSpark",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2937),
                          ),
                        ),

                        const SizedBox(height: 4),

                        const Text(
                          "Version 1.0.0",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// 📖 ABOUT SECTION
                  const Text(
                    "About QuoteSpark",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "QuoteSpark is your daily companion for motivation, inspiration, and positivity. "
                        "Whether you're starting your day or need a boost during tough moments, "
                        "QuoteSpark delivers meaningful quotes tailored just for you.",
                    style: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF4B5563),
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 25),

                  /// ✨ FEATURES
                  const Text(
                    "What you can do",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),

                  const SizedBox(height: 12),

                  _featureItem("✨ Get personalized quotes daily"),
                  _featureItem("❤️ Save your favorite quotes"),
                  _featureItem("📤 Share quotes with friends"),
                  _featureItem("🔍 Explore different categories"),
                  _featureItem("🎯 Choose topics you love"),

                  const SizedBox(height: 30),

                  /// 💜 FOOTER NOTE
                  const Center(
                    child: Text(
                      "Made with ❤️ for inspiration",
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 FEATURE ITEM WIDGET
  Widget _featureItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          const Icon(Icons.check_circle,
              size: 18, color: Color(0xFF8B5CF6)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF4B5563),
              ),
            ),
          ),
        ],
      ),
    );
  }
}