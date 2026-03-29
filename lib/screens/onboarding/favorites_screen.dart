import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quotesparkv2/screens/onboarding/settings_screen.dart';
import 'package:share_plus/share_plus.dart';

import 'dashboard_screen.dart';
import 'explore_screen.dart';
import 'categories_screen.dart';
import 'favorites_screen.dart';

class FavoritesScreen extends StatefulWidget {
  final String userId;

  const FavoritesScreen({super.key, required this.userId});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {

  int currentIndex = 3; // ⭐ Favorites selected

  /// 🎨 SOFT COLOR PALETTE
  static final List<Color> cardColors = [
    const Color(0xFFEEF2FF),
    const Color(0xFFFCE7F3),
    const Color(0xFFE0F2FE),
    const Color(0xFFECFDF5),
    const Color(0xFFFFF7ED),
    const Color(0xFFFFF1F2),
  ];

  @override
  Widget build(BuildContext context) {
    final favRef = FirebaseFirestore.instance
        .collection('users')
        .doc(widget.userId)
        .collection('favorites')
        .orderBy('timestamp', descending: true);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      /// 🔥 MODERN HEADER
      body: Stack(
          children: [
        /// 🎨 STATIC BACKGROUND BALLS
        Positioned(
        top: -60,
        left: -40,
        child: Container(
          width: 180,
          height: 180,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF8B5CF6).withOpacity(0.10),
          ),
        ),
      ),

      Positioned(
        bottom: -80,
        right: -50,
        child: Container(
          width: 220,
          height: 220,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFF472B6).withOpacity(0.10),
          ),
        ),
      ),

      Positioned(
        top: 250,
        right: -40,
        child: Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF60A5FA).withOpacity(0.10),
          ),
        ),
      ),

      Positioned(
        bottom: 180,
        left: -30,
        child: Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF34D399).withOpacity(0.10),
          ),
        ),
      ),

      Positioned(
        top: 400,
        left: 60,
        child: Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFFB923C).withOpacity(0.10),
          ),
        ),
      ),
            SafeArea(
        child: Column(
          children: [

            /// HEADER
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 16),
              child: Row(
                children: [

                  /// BACK BUTTON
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

                  /// TITLE
                  const Text(
                    "Your Favorites",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                ],
              ),

            ),

            /// BODY
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: favRef.snapshots(),
                builder: (context, snapshot) {

                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Center(
                        child: CircularProgressIndicator());
                  }

                  /// EMPTY STATE ✨
                  if (!snapshot.hasData ||
                      snapshot.data!.docs.isEmpty) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(
                          Icons.favorite_border,
                          size: 60,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 12),
                        Text(
                          "No favorites yet",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    );
                  }

                  final docs = snapshot.data!.docs;

                  return ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: docs.length,
                    itemBuilder: (context, index) {

                      final quote =
                      docs[index].data() as Map<String, dynamic>;

                      final quoteId = docs[index].id;

                      final cardColor =
                      cardColors[index % cardColors.length];

                      return Container(
                        margin:
                        const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius:
                          BorderRadius.circular(22),
                          boxShadow: [
                            BoxShadow(
                              color:
                              Colors.black.withOpacity(0.04),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            )
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.center,
                          children: [

                            Text(
                              quote['text'] ?? '',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF1F2937),
                                height: 1.5,
                              ),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              "- ${quote['author'] ?? 'Unknown'}",
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.grey,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.end,
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.favorite,
                                    color:
                                    Color(0xFF8B5CF6),
                                  ),
                                  onPressed: () async {
                                    await FirebaseFirestore
                                        .instance
                                        .collection('users')
                                        .doc(widget.userId)
                                        .collection('favorites')
                                        .doc(quoteId)
                                        .delete();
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
              ),
            ),
          ],
        ),
      ),
      ],
    ),


      /// 🔥 BOTTOM NAVIGATION (ADDED)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: const Color(0xFF8B5CF6),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {

          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => DashboardScreen(userId: widget.userId),
              ),
            );
            return;
          }

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ExploreScreen(userId: widget.userId),
              ),
            );
            return;
          }

          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CategoriesScreen(),
              ),
            );
            return;
          }

          if (index == 3) return;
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
}