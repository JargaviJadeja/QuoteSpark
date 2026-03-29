// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'dashboard_screen.dart';
//
// class NotificationTimeScreen extends StatefulWidget {
//   const NotificationTimeScreen({super.key});
//
//   @override
//   State<NotificationTimeScreen> createState() =>
//       _NotificationTimeScreenState();
// }
//
// class _NotificationTimeScreenState extends State<NotificationTimeScreen>
//     with SingleTickerProviderStateMixin {
//
//   String? selectedTime;
//   String? userId; // 🔥 stored safely here
//
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//
//   late AnimationController _controller;
//   late Animation<double> _fadeAnimation;
//
//   final List<Map<String, dynamic>> timeOptions = [
//     {
//       'title': 'Morning',
//       'range': '(7 AM – 12 PM)',
//       'icon': Icons.wb_sunny_outlined
//     },
//     {
//       'title': 'Afternoon',
//       'range': '(12 PM – 4 PM)',
//       'icon': Icons.light_mode_outlined
//     },
//     {
//       'title': 'Evening',
//       'range': '(4 PM – 8 PM)',
//       'icon': Icons.nights_stay_outlined
//     },
//     {
//       'title': 'Night',
//       'range': '(8 PM – 11 PM)',
//       'icon': Icons.dark_mode_outlined
//     },
//   ];
//
//   final List<Color> colors = [
//     const Color(0xFF8B5CF6), // purple
//     const Color(0xFFF472B6), // pink
//     const Color(0xFFFB923C), // orange
//     const Color(0xFFFB7185), // red
//   ];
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
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//
//     /// 🔥 SAFELY GET USER ID ONCE
//     final args = ModalRoute.of(context)?.settings.arguments;
//
//     if (args != null && args is String) {
//       userId = args;
//     } else {
//       debugPrint("⚠️ No userId received");
//     }
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   /// 🔥 SAVE WITH USER ID (SAFE)
//   Future<void> saveNotificationTime() async {
//     try {
//       if (userId == null) {
//         debugPrint("❌ Cannot save — userId is null");
//         return;
//       }
//
//       await _firestore.collection('users').doc(userId).set({
//         'notificationTime': selectedTime,
//       }, SetOptions(merge: true));
//
//       debugPrint("✅ Notification time saved");
//     } catch (e) {
//       debugPrint("❌ Error saving notification time: $e");
//     }
//   }
//
//   /// Floating particles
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
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       resizeToAvoidBottomInset: true,
//       body: Stack(
//         children: [
//
//           /// Background
//           Container(color: const Color(0xFFF8FAFC)),
//
//           /// Floating particles
//           _floatingBall(120, 100, 20, 20, const Color(0xFF8B5CF6)),
//           _floatingBall(80, 420, 300, 18, const Color(0xFFF472B6)),
//           _floatingBall(60, 250, 80, 15, const Color(0xFFFB923C)),
//           _floatingBall(100, 600, 220, 22, const Color(0xFFFB7185)),
//
//           /// Main UI
//           SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.all(24),
//               child: FadeTransition(
//                 opacity: _fadeAnimation,
//                 child: Column(
//                   children: [
//
//                     const SizedBox(height: 40),
//
//                     /// Title
//                     const Text(
//                       'When should we inspire you?',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 26,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFF1F2937),
//                       ),
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     const Text(
//                       'Choose your preferred time to receive daily motivation.',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 15,
//                         color: Color(0xFF6B7280),
//                       ),
//                     ),
//
//                     const SizedBox(height: 40),
//
//                     /// OPTIONS
//                     Expanded(
//                       child: ListView.builder(
//                         itemCount: timeOptions.length,
//                         itemBuilder: (context, index) {
//                           final option = timeOptions[index];
//                           final isSelected =
//                               selectedTime == option['title'];
//                           final color = colors[index];
//
//                           return Padding(
//                             padding: const EdgeInsets.only(bottom: 14),
//                             child: GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedTime = option['title'];
//                                 });
//                               },
//                               child: AnimatedContainer(
//                                 duration: const Duration(milliseconds: 250),
//                                 padding: const EdgeInsets.symmetric(
//                                     vertical: 18, horizontal: 18),
//                                 decoration: BoxDecoration(
//                                   color: isSelected
//                                       ? color.withOpacity(0.15)
//                                       : Colors.white,
//                                   borderRadius: BorderRadius.circular(18),
//                                   border: Border.all(
//                                     color: isSelected
//                                         ? color
//                                         : Colors.grey.shade200,
//                                     width: 1.5,
//                                   ),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color:
//                                       Colors.black.withOpacity(0.04),
//                                       blurRadius: 10,
//                                       offset: const Offset(0, 5),
//                                     ),
//                                   ],
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     Icon(option['icon'], color: color),
//                                     const SizedBox(width: 14),
//
//                                     /// TEXT + RANGE
//                                     Expanded(
//                                       child: Column(
//                                         crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             option['title'],
//                                             style: const TextStyle(
//                                               fontSize: 16,
//                                               fontWeight: FontWeight.w600,
//                                               color: Color(0xFF1F2937),
//                                             ),
//                                           ),
//                                           Text(
//                                             option['range'],
//                                             style: const TextStyle(
//                                               fontSize: 13,
//                                               color: Color(0xFF6B7280),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//
//                                     if (isSelected)
//                                       Icon(Icons.check_circle,
//                                           color: color),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//
//                     /// BUTTON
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
//                         onPressed: selectedTime == null
//                             ? null
//                             : () async {
//                           await saveNotificationTime();
//
//                           Navigator.pushReplacement(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) =>
//                               const DashboardScreen(),
//                             ),
//                           );
//                         },
//                         child: const Text(
//                           'Continue',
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
import '../../routes/app_routes.dart';

class NotificationTimeScreen extends StatefulWidget {
  const NotificationTimeScreen({super.key});

  @override
  State<NotificationTimeScreen> createState() =>
      _NotificationTimeScreenState();
}

class _NotificationTimeScreenState extends State<NotificationTimeScreen>
    with SingleTickerProviderStateMixin {

  String? selectedTime;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  final List<Map<String, dynamic>> timeOptions = [
    {'title': 'Morning (7AM - 12PM)', 'value': 'morning', 'icon': Icons.wb_sunny_outlined},
    {'title': 'Afternoon (12PM - 4PM)', 'value': 'afternoon', 'icon': Icons.light_mode_outlined},
    {'title': 'Evening (4PM - 8PM)', 'value': 'evening', 'icon': Icons.nights_stay_outlined},
    {'title': 'Night (8PM - 11PM)', 'value': 'night', 'icon': Icons.dark_mode_outlined},
  ];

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

  /// 🔥 SAVE TIME
  Future<void> saveNotificationTime(
      String userId, String selectedTime) async {
    try {
      await _firestore.collection('users').doc(userId).set({
        'notificationTime': selectedTime,
      }, SetOptions(merge: true));

      debugPrint("Notification time saved successfully");
    } catch (e) {
      debugPrint("Error saving notification time: $e");
    }
  }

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

    /// ✅ GET USER ID
    final args = ModalRoute.of(context)?.settings.arguments;

    if (args == null) {
      debugPrint("⚠️ No userId received");

      return const Scaffold(
        body: Center(child: Text("Error: No user found")),
      );
    }

    final String userId = args as String;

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
                  children: [

                    const SizedBox(height: 40),

                    const Text(
                      'When should we inspire you?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Choose your preferred time',
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF6B7280),
                      ),
                    ),

                    const SizedBox(height: 40),

                    /// OPTIONS
                    Expanded(
                      child: ListView.builder(
                        itemCount: timeOptions.length,
                        itemBuilder: (context, index) {
                          final option = timeOptions[index];
                          final isSelected =
                              selectedTime == option['value'];

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedTime = option['value'];
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 14),
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFF8B5CF6)
                                    .withOpacity(0.15)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: isSelected
                                      ? const Color(0xFF8B5CF6)
                                      : Colors.grey.shade400,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(option['icon'],
                                      color: const Color(0xFF8B5CF6)),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(option['title']),
                                  ),
                                  if (isSelected)
                                    const Icon(Icons.check_circle,
                                        color: Color(0xFF8B5CF6)),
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
                        onPressed: selectedTime == null
                            ? null
                            : () async {
                          await saveNotificationTime(
                              userId, selectedTime!);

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