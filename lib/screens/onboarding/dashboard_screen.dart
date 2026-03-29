//
//
//
//
//
//
// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// import 'favorites_screen.dart';
// import 'notification_screen.dart';
// import 'explore_screen.dart';
// import 'package:share_plus/share_plus.dart';
//
// class DashboardScreen extends StatefulWidget {
//   const DashboardScreen({super.key});
//
//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }
//
// final Map<String, Color> topicColors = {
//   "self-esteem": const Color(0xFF8B5CF6),
//   "emotional support": const Color(0xFFF472B6),
//   "relationships": const Color(0xFF60A5FA),
//   "positive thinking": const Color(0xFF34D399),
//   "spirituality": const Color(0xFFF59E0B),
//   "goal achievement": const Color(0xFFFB7185),
// };
//
// class _DashboardScreenState extends State<DashboardScreen> {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//
//
//   final List<Color> cardColors = [
//     const Color(0xFF8B5CF6), // purple
//     const Color(0xFFF472B6), // pink
//     const Color(0xFF60A5FA), // blue
//     const Color(0xFF34D399), // green
//     const Color(0xFFF59E0B), // orange
//     const Color(0xFFFB7185), // red
//   ];
//
//
//   Color _getTopicColor(String topic) {
//     final colors = [
//       const Color(0xFF8B5CF6), // purple
//       const Color(0xFFF472B6), // pink
//       const Color(0xFFFB923C), // orange
//       const Color(0xFF34D399), // green
//     ];
//
//     return colors[topic.hashCode % colors.length];
//   }
//
//   String userName = "User";
//   List<String> selectedTopics = [];
//   Map<String, dynamic>? dailyQuote;
//
//   int currentIndex = 0;
//   String? userId; // 🔥 IMPORTANT
//
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//
//     /// 🔥 GET USER ID FROM ROUTE
//     final args = ModalRoute.of(context)?.settings.arguments;
//
//     if (args != null && userId == null) {
//       userId = args as String;
//       loadUserData();
//     }
//
//     loadDailyQuote();
//   }
//
//   /// 🔥 FETCH USER DATA (FIXED)
//   Future<void> loadUserData() async {
//     if (userId == null) return;
//
//     final doc = await _firestore.collection('users').doc(userId).get();
//
//     if (doc.exists) {
//       final user = doc.data()!;
//
//       // ✅ Check if the widget is still in the tree before calling setState
//       if (!mounted) return;
//
//       setState(() {
//         userName = user['name'] ?? "User";
//         selectedTopics = List<String>.from(user['selectedTopics'] ?? []);
//       });
//     }
//   }
//
//   /// 🔥 DAILY QUOTE
//   Future<void> loadDailyQuote() async {
//     final snapshot = await FirebaseFirestore.instance.collection('quotes').get();
//     final quotes = snapshot.docs;
//
//     if (quotes.isEmpty) return;
//
//     final today = DateTime.now();
//     final seed = today.year + today.month + today.day;
//     final index = seed % quotes.length;
//
//     // ✅ Check if the widget is still in the tree before calling setState
//     if (!mounted) return;
//
//     setState(() {
//       dailyQuote = quotes[index].data();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8FAFC),
//
//       body: SafeArea(
//         child: userId == null
//             ? const Center(child: CircularProgressIndicator()) // Wait for userId to load
//             : IndexedStack( // Use IndexedStack to keep the scroll position of tabs
//           index: currentIndex,
//           children: [
//             _buildHome(),
//             ExploreScreen(userId: userId!), // Use ! because we checked for null above
//             _buildPlaceholder(), // Categories
//             const SizedBox.shrink(), // Favorites is handled by Navigator.push
//             _buildPlaceholder(), // Settings
//           ],
//         ),
//       ),
//
//       /// 🔥 BOTTOM NAV
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: currentIndex,
//         selectedItemColor: const Color(0xFF8B5CF6),
//         unselectedItemColor: Colors.grey,
//         type: BottomNavigationBarType.fixed,
//         onTap: (index) {
//           if (index == 3) {
//             /// 🔥 OPEN FAVORITES SCREEN
//             if (userId != null) {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => FavoritesScreen(userId: userId!),
//                 ),
//               );
//             }
//             return;
//           }
//
//           setState(() {
//             currentIndex = index;
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(
//               icon: Icon(Icons.home_outlined), label: "Home"),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.explore_outlined), label: "Explore"),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.grid_view_rounded), label: "Categories"),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.favorite_border), label: "Favorites"),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.settings_outlined), label: "Settings"),
//         ],
//       ),
//     );
//   }
//
//   /// ================= HOME =================
//   Widget _buildHome() {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//
//           /// HEADER
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//
//               /// LEFT SIDE (TEXT)
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Hello, $userName 👋",
//                     style: const TextStyle(
//                       fontSize: 26,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF1F2937),
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   const Text(
//                     "Your daily dose of inspiration",
//                     style: TextStyle(color: Colors.grey),
//                   ),
//                 ],
//               ),
//
//               /// 🔔 RIGHT SIDE BUTTON
//               Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   shape: BoxShape.circle,
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.05),
//                       blurRadius: 10,
//                     )
//                   ],
//                 ),
//                 child: IconButton(
//                   icon: const Icon(
//                     Icons.notifications_none,
//                     color: Color(0xFF8B5CF6),
//                   ),
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) =>
//                         const NotificationScreen(),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//
//           const SizedBox(height: 6),
//
//           // const Text(
//           //   "Your daily dose of inspiration",
//           //   style: TextStyle(color: Colors.grey),
//           // ),
//
//           const SizedBox(height: 25),
//
//           /// DAILY QUOTE
//           if (dailyQuote != null)
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(24),
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [
//                     Color(0xFF8B5CF6),
//                     Color(0xFFF472B6),
//                   ],
//                 ),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Column(
//                 children: [
//                   const Icon(Icons.auto_awesome,
//                       color: Colors.white, size: 30),
//                   const SizedBox(height: 12),
//                   Text(
//                     dailyQuote!['text'] ?? '',
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       height: 1.5,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     "- ${dailyQuote!['author'] ?? 'Unknown'}",
//                     style: const TextStyle(color: Colors.white70),
//                   ),
//                 ],
//               ),
//             ),
//
//           const SizedBox(height: 30),
//
//           /// TOPICS
//           const Text(
//             "Your Topics",
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//
//           const SizedBox(height: 15),
//
//           Wrap(
//             spacing: 10,
//             children: selectedTopics.map((topic) {
//               return Chip(
//                 label: Text(
//                   topic,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 backgroundColor: _getTopicColor(topic),
//                 padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//               );
//             }).toList(),
//           ),
//
//           const SizedBox(height: 30),
//
//           /// PERSONALIZED QUOTES
//           const Text(
//             "Quotes for You",
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//
//           const SizedBox(height: 15),
//
//           _buildQuotesList(selectedTopics),
//         ],
//       ),
//     );
//   }
//
//   /// ================= EXPLORE =================
//   Widget _buildExplore() {
//     return Column(
//       children: [
//         const SizedBox(height: 20),
//         const Text(
//           "Explore Quotes",
//           style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 10),
//         Expanded(child: _buildQuotesList(null)),
//       ],
//     );
//   }
//
//   /// ================= QUOTES LIST =================
//   Widget _buildQuotesList(List<String>? topics) {
//     Query query = _firestore.collection('quotes');
//
//     if (topics != null && topics.isNotEmpty) {
//       query = query.where('topic', whereIn: topics);
//     }
//
//     return StreamBuilder<QuerySnapshot>(
//       stream: query.snapshots(),
//       builder: (context, snapshot) {
//
//         if (!snapshot.hasData) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         final docs = snapshot.data!.docs;
//         docs.shuffle(Random());
//
//         return ListView.builder(
//           shrinkWrap: true,
//           physics: topics != null
//               ? const NeverScrollableScrollPhysics()
//               : null,
//           itemCount: docs.length,
//           itemBuilder: (context, index) {
//
//             final quote =
//             docs[index].data() as Map<String, dynamic>;
//
//             final quoteId = docs[index].id;
//
//             /// ✅ RANDOM COLOR (STABLE)
//             final cardColor =
//             cardColors[index % cardColors.length];
//
//             return Container(
//               margin: const EdgeInsets.only(bottom: 15),
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: cardColor.withOpacity(0.12),
//                 borderRadius: BorderRadius.circular(18),
//                 border: Border.all(
//                   color: cardColor.withOpacity(0.4),
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: cardColor.withOpacity(0.15),
//                     blurRadius: 12,
//                     offset: const Offset(0, 6),
//                   )
//                 ],
//               ),
//               child: Column(
//                 children: [
//
//                   /// QUOTE TEXT
//                   Text(
//                     quote['text'] ?? '',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 17,
//                       fontWeight: FontWeight.w500,
//                       color: cardColor.withOpacity(0.9),
//                     ),
//                   ),
//
//                   const SizedBox(height: 10),
//
//                   /// AUTHOR
//                   Text(
//                     "- ${quote['author'] ?? 'Unknown'}",
//                     style: TextStyle(
//                       fontSize: 13,
//                       color: cardColor.withOpacity(0.7),
//                     ),
//                   ),
//
//                   const SizedBox(height: 10),
//
//                   /// ACTIONS
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//
//                       /// ❤️ FAVORITE
//                       StreamBuilder<DocumentSnapshot>(
//                         stream: _firestore
//                             .collection('users')
//                             .doc(userId)
//                             .collection('favorites')
//                             .doc(quoteId)
//                             .snapshots(),
//                         builder: (context, favSnapshot) {
//
//                           final isFavorited =
//                               favSnapshot.data?.exists ?? false;
//
//                           return IconButton(
//                             icon: Icon(
//                               isFavorited
//                                   ? Icons.favorite
//                                   : Icons.favorite_border,
//                               color: isFavorited
//                                   ? const Color(0xFF8B5CF6)
//                                   : Colors.grey,
//                             ),
//                             onPressed: () async {
//                               if (userId == null) return;
//
//                               final favRef = _firestore
//                                   .collection('users')
//                                   .doc(userId)
//                                   .collection('favorites')
//                                   .doc(quoteId);
//
//                               if (isFavorited) {
//                                 await favRef.delete();
//                               } else {
//                                 await favRef.set({
//                                   'text': quote['text'],
//                                   'author': quote['author'],
//                                   'topic': quote['topic'],
//                                   'timestamp':
//                                   FieldValue.serverTimestamp(),
//                                 });
//                               }
//                             },
//                           );
//                         },
//                       ),
//
//                       IconButton(
//                         icon: const Icon(Icons.share, color: Colors.grey),
//                         onPressed: () {
//                           // We create a clean, professional string with branding
//                           final String shareMessage =
//                               '“${quote['text']}”\n\n' // The Quote
//                               '— ${quote['author'] ?? 'Unknown'}\n\n' // The Author
//                               '________________________\n' // Visual Separator
//                               '✨ Shared via QuoteSpark';
//
//                           Share.share(
//                             shareMessage,
//                             subject: 'Daily Inspiration from QuoteSpark',
//                           );
//                         },
//                       ),
//                     ],
//                   )
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
//
//   /// ================= PLACEHOLDER =================
//   Widget _buildPlaceholder() {
//     return const Center(
//       child: Text("Coming Soon 🚀"),
//     );
//   }
// }











import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quotesparkv2/screens/onboarding/settings_screen.dart';
import 'categories_screen.dart';

import 'favorites_screen.dart';
import 'notification_screen.dart';
import 'explore_screen.dart';
import 'package:share_plus/share_plus.dart';

class DashboardScreen extends StatefulWidget {
  final String userId; // 🔥 REQUIRED

  const DashboardScreen({super.key, required this.userId});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

final Map<String, Color> topicColors = {
  "self-esteem": const Color(0xFF8B5CF6),
  "emotional support": const Color(0xFFF472B6),
  "relationships": const Color(0xFF60A5FA),
  "positive thinking": const Color(0xFF34D399),
  "spirituality": const Color(0xFFF59E0B),
  "goal achievement": const Color(0xFFFB7185),
};

class _DashboardScreenState extends State<DashboardScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final List<Color> cardColors = [
    const Color(0xFF8B5CF6), // purple
    const Color(0xFFF472B6), // pink
    const Color(0xFF60A5FA), // blue
    const Color(0xFF34D399), // green
    const Color(0xFFF59E0B), // orange
    const Color(0xFFFB7185), // red
  ];

  Color _getTopicColor(String topic) {
    final colors = [
      const Color(0xFF8B5CF6), // purple
      const Color(0xFFF472B6), // pink
      const Color(0xFFFB923C), // orange
      const Color(0xFF34D399), // green
    ];

    return colors[topic.hashCode % colors.length];
  }

  String userName = "QuoteSeeker!✨";
  List<String> selectedTopics = [];
  Map<String, dynamic>? dailyQuote;

  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    loadUserData();
    loadDailyQuote();
  }

  /// 🔥 FETCH USER DATA

  Future<void> loadUserData() async {
    try {
      final doc = await _firestore.collection('users').doc(widget.userId).get();
      print('🔥 User doc snapshot: ${doc.data()}'); // 🔥 debug

      if (doc.exists && doc.data() != null) {
        final user = doc.data()!;
        if (!mounted) return;

        setState(() {
          userName = user['name'] ?? "QuoteSeeker!✨";
          selectedTopics = List<String>.from(user['selectedTopics'] ?? []);
        });

        print("✅ Received userName: $userName");
        print("✅ Received selectedTopics: $selectedTopics");
      } else {
        print("❌ User doc does not exist or is empty");
      }
    } catch (e) {
      print("❌ Error fetching user data: $e");
    }
  }

  /// 🔥 DAILY QUOTE
  Future<void> loadDailyQuote() async {
    final snapshot = await FirebaseFirestore.instance.collection('quotes').get();
    final quotes = snapshot.docs;

    if (quotes.isEmpty) return;

    final today = DateTime.now();
    final seed = today.year + today.month + today.day;
    final index = seed % quotes.length;

    // ✅ Check if the widget is still in the tree before calling setState
    if (!mounted) return;

    setState(() {
      dailyQuote = quotes[index].data();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: IndexedStack(
          index: currentIndex,
          children: [
            _buildHome(),
            _buildPlaceholder(),
            _buildPlaceholder(), // Categories
            const SizedBox.shrink(), // Favorites is handled by Navigator.push
            _buildPlaceholder(), // Settings
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: const Color(0xFF8B5CF6),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ExploreScreen(userId: widget.userId),
              ),
            );
            return;
          } //

          if (index == 2) {
            // 🔥 OPEN CATEGORIES SCREEN
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CategoriesScreen(),
              ),
            );
            return; // stop setState
          }
          if (index == 3) {
            /// 🔥 OPEN FAVORITES SCREEN
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => FavoritesScreen(userId: widget.userId),
              ),
            );
            return;
          }

          if (index == 4) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SettingsScreen(userId: widget.userId),
              ),
            );
            return;
          }

          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.explore_outlined), label: "Explore"),
          BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_rounded), label: "Categories"),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border), label: "Favorites"),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined), label: "Settings"),
        ],
      ),
    );
  }

  /// ================= HOME =================
  Widget _buildHome() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// LEFT SIDE (TEXT)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hello, $userName 👋",
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Your daily dose of inspiration",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),

              /// 🔔 RIGHT SIDE BUTTON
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
                // child: IconButton(
                //   icon: const Icon(
                //     Icons.notifications_none,
                //     color: Color(0xFF8B5CF6),
                //   ),
                //   onPressed: () {
                //     Navigator.push(
                //       context,
                //       MaterialPageRoute(
                //         builder: (context) => const NotificationScreen(),
                //       ),
                //     );
                //   },
                // ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          /// DAILY QUOTE
          if (dailyQuote != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF8B5CF6),
                    Color(0xFFF472B6),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Icon(Icons.auto_awesome,
                      color: Colors.white, size: 30),
                  const SizedBox(height: 12),
                  Text(
                    dailyQuote!['text'] ?? '',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "- ${dailyQuote!['author'] ?? 'Unknown'}",
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 30),

          /// TOPICS
          // const Text(
          //   "Your Topics",
          //   style: TextStyle(
          //     fontSize: 18,
          //     fontWeight: FontWeight.bold,
          //   ),
          // ),
          //
          // const SizedBox(height: 15),
          //
          // Wrap(
          //   spacing: 10,
          //   children: selectedTopics.map((topic) {
          //     return Chip(
          //       label: Text(
          //         topic,
          //         style: const TextStyle(
          //           color: Colors.white,
          //           fontWeight: FontWeight.w500,
          //         ),
          //       ),
          //       backgroundColor: _getTopicColor(topic),
          //       padding:
          //       const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          //     );
          //   }).toList(),
          // ),

          const SizedBox(height: 30),

          /// PERSONALIZED QUOTES
          const Text(
            "Quotes for You",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          _buildQuotesList(selectedTopics),
        ],
      ),
    );
  }

  /// ================= QUOTES LIST =================
  Widget _buildQuotesList(List<String>? topics) {
    Query query = _firestore.collection('quotes');

    if (topics != null && topics.isNotEmpty) {
      query = query.where('topic', whereIn: topics);
    }

    return StreamBuilder<QuerySnapshot>(
      stream: query.snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final docs = snapshot.data!.docs;
        docs.shuffle(Random());

        return ListView.builder(
          shrinkWrap: true,
          physics: topics != null ? const NeverScrollableScrollPhysics() : null,
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final quote = docs[index].data() as Map<String, dynamic>;
            final quoteId = docs[index].id;
            final cardColor = cardColors[index % cardColors.length];

            return Container(
              margin: const EdgeInsets.only(bottom: 15),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: cardColor.withOpacity(0.4),
                ),
                boxShadow: [
                  BoxShadow(
                    color: cardColor.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  )
                ],
              ),
              child: Column(
                children: [
                  Text(
                    quote['text'] ?? '',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                      color: cardColor.withOpacity(0.9),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "- ${quote['author'] ?? 'Unknown'}",
                    style: TextStyle(
                      fontSize: 13,
                      color: cardColor.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      StreamBuilder<DocumentSnapshot>(
                        stream: _firestore
                            .collection('users')
                            .doc(widget.userId)
                            .collection('favorites')
                            .doc(quoteId)
                            .snapshots(),
                        builder: (context, favSnapshot) {
                          final isFavorited =
                              favSnapshot.data?.exists ?? false;

                          return IconButton(
                            icon: Icon(
                              isFavorited
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: isFavorited
                                  ? const Color(0xFF8B5CF6)
                                  : Colors.grey,
                            ),
                            onPressed: () async {
                              final favRef = _firestore
                                  .collection('users')
                                  .doc(widget.userId)
                                  .collection('favorites')
                                  .doc(quoteId);

                              if (isFavorited) {
                                await favRef.delete();
                              } else {
                                await favRef.set({
                                  'text': quote['text'],
                                  'author': quote['author'],
                                  'topic': quote['topic'],
                                  'timestamp': FieldValue.serverTimestamp(),
                                });
                              }
                            },
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.share, color: Colors.grey),
                        onPressed: () {
                          final String shareMessage =
                              '“${quote['text']}”\n\n'
                              '— ${quote['author'] ?? 'Unknown'}\n\n'
                              '________________________\n'
                              '✨ Shared via QuoteSpark';

                          Share.share(
                            shareMessage,
                            subject: 'Daily Inspiration from QuoteSpark',
                          );
                        },
                      ),
                    ],
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  /// ================= PLACEHOLDER =================
  Widget _buildPlaceholder() {
    return const Center(
      child: Text("Coming Soon 🚀"),
    );
  }
}