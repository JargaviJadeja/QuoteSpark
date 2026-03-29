// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import '../../routes/app_routes.dart';
//
// class PersonalizeTopicsScreen extends StatefulWidget {
//   const PersonalizeTopicsScreen({super.key});
//
//   @override
//   State<PersonalizeTopicsScreen> createState() =>
//       _PersonalizeTopicsScreenState();
// }
//
// class _PersonalizeTopicsScreenState extends State<PersonalizeTopicsScreen>
//     with SingleTickerProviderStateMixin {
//
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//
//   final Map<String, bool> topics = {
//     'Self-esteem': false,
//     'Emotional support': false,
//     'Relationships': false,
//     'Positive thinking': false,
//     'Spirituality': false,
//     'Goal achievement': false,
//   };
//
//   late AnimationController _controller;
//   late Animation<double> _fadeAnimation;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..forward();
//
//     _fadeAnimation =
//         CurvedAnimation(parent: _controller, curve: Curves.easeIn);
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   Future<void> saveTopics(String userId, List<String> selectedTopics) async {
//     try {
//       await _firestore.collection('users').doc(userId).set({
//         'selectedTopics': selectedTopics,
//       }, SetOptions(merge: true));
//
//       debugPrint("Topics saved successfully");
//     } catch (e) {
//       debugPrint("Error saving topics: $e");
//     }
//   }
//
//   Widget _floatingBall(
//       double size, double top, double left, double move, Color color) {
//     return AnimatedBuilder(
//       animation: _controller,
//       builder: (_, child) {
//         return Positioned(
//           top: top + sin(_controller.value * 2 * pi) * move,
//           left: left + cos(_controller.value * 2 * pi) * move / 2,
//           child: Container(
//             height: size,
//             width: size,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: color.withOpacity(0.12),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   final List<Color> topicColors = [
//     const Color(0xFF8B5CF6),
//     const Color(0xFFF472B6),
//     const Color(0xFFFB923C),
//     const Color(0xFFFB7185),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//
//     /// 🔥 RECEIVE USER ID
//     final userId =
//     ModalRoute.of(context)!.settings.arguments as String;
//
//     final topicList = topics.keys.toList();
//
//     return Scaffold(
//       resizeToAvoidBottomInset: true,
//       body: Stack(
//         children: [
//
//           Container(color: const Color(0xFFF8FAFC)),
//
//           _floatingBall(120, 100, 20, 20, const Color(0xFF8B5CF6)),
//           _floatingBall(80, 420, 300, 18, const Color(0xFFF472B6)),
//           _floatingBall(60, 250, 80, 15, const Color(0xFFFB923C)),
//           _floatingBall(100, 600, 220, 22, const Color(0xFFFB7185)),
//
//           SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.all(24),
//               child: FadeTransition(
//                 opacity: _fadeAnimation,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//
//                     const SizedBox(height: 10),
//
//                     const Text(
//                       'What topics resonate\nwith you?',
//                       style: TextStyle(
//                         fontSize: 26,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFF1F2937),
//                       ),
//                     ),
//
//                     const SizedBox(height: 12),
//
//                     const Text(
//                       'Choose topics to personalize your daily quotes.',
//                       style: TextStyle(
//                         fontSize: 15,
//                         color: Color(0xFF6B7280),
//                       ),
//                     ),
//
//                     const SizedBox(height: 30),
//
//                     Expanded(
//                       child: GridView.builder(
//                         itemCount: topicList.length,
//                         gridDelegate:
//                         const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2,
//                           mainAxisSpacing: 14,
//                           crossAxisSpacing: 14,
//                           childAspectRatio: 2.4,
//                         ),
//                         itemBuilder: (context, index) {
//                           final topic = topicList[index];
//                           final isSelected = topics[topic]!;
//                           final color =
//                           topicColors[index % topicColors.length];
//
//                           return GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 topics[topic] = !isSelected;
//                               });
//                             },
//                             child: AnimatedContainer(
//                               duration: const Duration(milliseconds: 250),
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 16),
//                               decoration: BoxDecoration(
//                                 color: isSelected
//                                     ? color.withOpacity(0.15)
//                                     : Colors.white,
//                                 borderRadius: BorderRadius.circular(18),
//                                 border: Border.all(
//                                   color: isSelected
//                                       ? color
//                                       : Colors.grey.shade200,
//                                   width: 1.5,
//                                 ),
//                               ),
//                               child: Row(
//                                 mainAxisAlignment:
//                                 MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Expanded(
//                                     child: Text(
//                                       topic,
//                                       style: const TextStyle(
//                                         fontSize: 15,
//                                         fontWeight: FontWeight.w500,
//                                         color: Color(0xFF1F2937),
//                                       ),
//                                     ),
//                                   ),
//                                   if (isSelected)
//                                     Icon(Icons.check_circle,
//                                         color: color, size: 20),
//                                 ],
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//
//                     SizedBox(
//                       width: double.infinity,
//                       height: 52,
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFF8B5CF6),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(30),
//                           ),
//                         ),
//                         onPressed: () async {
//                           final selectedTopics = topics.entries
//                               .where((e) => e.value)
//                               .map((e) => e.key)
//                               .toList();
//
//                           if (selectedTopics.isEmpty) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 content:
//                                 Text("Please select at least one topic"),
//                               ),
//                             );
//                             return;
//                           }
//
//                           await saveTopics(userId, selectedTopics);
//
//                           Navigator.pushNamed(
//                               context, AppRoutes.notificationTime);
//                         },
//                         child: const Text(
//                           'Next',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }













import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../routes/app_routes.dart';

class PersonalizeTopicsScreen extends StatefulWidget {
  const PersonalizeTopicsScreen({super.key});

  @override
  State<PersonalizeTopicsScreen> createState() =>
      _PersonalizeTopicsScreenState();
}

class _PersonalizeTopicsScreenState extends State<PersonalizeTopicsScreen>
    with SingleTickerProviderStateMixin {

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final Map<String, bool> topics = {
    'Self-esteem': false,
    'Emotional support': false,
    'Relationships': false,
    'Positive thinking': false,
    'Spirituality': false,
    'Goal achievement': false,
  };

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..forward();

    _fadeAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeIn);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// 🔥 SAVE TOPICS
  Future<void> saveTopics(String userId, List<String> selectedTopics) async {
    try {
      await _firestore.collection('users').doc(userId).set({
        'selectedTopics': selectedTopics,
      }, SetOptions(merge: true));

      debugPrint("Topics saved successfully");
    } catch (e) {
      debugPrint("Error saving topics: $e");
    }
  }

  /// Floating animation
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

  final List<Color> topicColors = [
    const Color(0xFF8B5CF6),
    const Color(0xFFF472B6),
    const Color(0xFFFB923C),
    const Color(0xFFFB7185),
  ];

  @override
  Widget build(BuildContext context) {

    /// ✅ GET USER ID
    final args = ModalRoute.of(context)?.settings.arguments;

    if (args == null) {
      debugPrint("⚠️ No userId received");

      return const Scaffold(
        body: Center(child: Text("Error: No user found")),
      );
    }

    final String userId = args as String;

    final topicList = topics.keys.toList();

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [

          Container(color: const Color(0xFFF8FAFC)),

          _floatingBall(120, 100, 20, 20, const Color(0xFF8B5CF6)),
          _floatingBall(80, 420, 300, 18, const Color(0xFFF472B6)),
          _floatingBall(60, 250, 80, 15, const Color(0xFFFB923C)),
          _floatingBall(100, 600, 220, 22, const Color(0xFFFB7185)),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const SizedBox(height: 10),

                    const Text(
                      'What topics resonate\nwith you?',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Choose topics to personalize your daily quotes.',
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF6B7280),
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// GRID
                    Expanded(
                      child: GridView.builder(
                        itemCount: topicList.length,
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 14,
                          childAspectRatio: 2.4,
                        ),
                        itemBuilder: (context, index) {
                          final topic = topicList[index];
                          final isSelected = topics[topic]!;
                          final color = topicColors[index % topicColors.length];

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                topics[topic] = !isSelected;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? color.withOpacity(0.15)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(50),
                                border: Border.all(
                                  color: isSelected
                                      ? color
                                      : Colors.grey.shade400,
                                  width: 1.5,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      topic,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF1F2937),
                                      ),
                                    ),
                                  ),
                                  if (isSelected)
                                    Icon(Icons.check_circle, color: color),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    /// BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF8B5CF6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () async {
                          final selectedTopics = topics.entries
                              .where((e) => e.value)
                              .map((e) => e.key)
                              .toList();

                          if (selectedTopics.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    "Please select at least one topic"),
                              ),
                            );
                            return;
                          }

                          await saveTopics(userId, selectedTopics);

                          /// 🔥 MARK ONBOARDING COMPLETE
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.setBool('isTopicsSelected', true);

                          /// 🔥 GO TO DASHBOARD
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.dashboard,
                            arguments: userId,
                          );
                        },
                        child: const Text(
                          'Continue',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}






























