import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:quotesparkv2/screens/onboarding/settings_screen.dart';
import 'package:share_plus/share_plus.dart';
import 'categories_screen.dart';
import 'dashboard_screen.dart';
import 'favorites_screen.dart';
import 'quote_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  final String userId;
  const ExploreScreen({super.key, required this.userId});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";
  bool _isSearching = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      body: SafeArea(
        child: Column(
          children: [
            /// 🔥 STATIC HEADER (Stays at the top while grid scrolls)
            /// 🔥 STATIC HEADER WITH BACK ARROW
            /// 🔥 STATIC HEADER WITH DIRECT DASHBOARD REDIRECT
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 24, 20, 16),
              child: Row(
                children: [
                  /// ⬅️ BACK TO DASHBOARD
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, size: 22, color: Color(0xFF1F2937)),
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DashboardScreen(userId: widget.userId), // pass userId here
                        ),
                            (route) => false,
                      );

                    },
                  ),

                  const SizedBox(width: 4),

                  /// THE REST OF YOUR SEARCH/TITLE LOGIC
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _isSearching
                            ? Expanded(
                          child: TextField(
                            controller: _searchController,
                            autofocus: true,
                            decoration: InputDecoration(
                              hintText: "Search quotes...",
                              border: InputBorder.none,
                            ),
                            onChanged: (value) {
                              setState(() {
                                _searchQuery = value.toLowerCase();
                              });
                            },
                          ),
                        )
                            : const Text(
                          "Explore",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF0F172A),
                          ),
                        ),

                        IconButton(
                          icon: Icon(_isSearching ? Icons.close : Icons.search, color: const Color(0xFF8B5CF6)),
                          onPressed: () {
                            setState(() {
                              _isSearching = !_isSearching;
                              if (!_isSearching) {
                                _searchController.clear();
                                _searchQuery = "";
                              }
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// 🔥 THE SCROLLABLE PINTEREST GRID
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    sliver: ExploreQuotesGrid(
                      userId: widget.userId,
                      searchQuery: _searchQuery,
                    ),
                  ),
                  // Bottom spacing for navigation bar clearance
                  const SliverToBoxAdapter(child: SizedBox(height: 80)),
                ],
              ),
            ),
          ],
        ),
      ),

      /// 🔥 BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1, // Explore selected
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
            return; // already on explore
          }

          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const CategoriesScreen(),
              ),
            );
            return;
          }

          if (index == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => FavoritesScreen(userId: widget.userId),
              ),
            );
            return;
          }

          if (index == 4) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => SettingsScreen(userId: widget.userId),
              ),
            );
            return;
          }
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

class ExploreQuotesGrid extends StatelessWidget {
  final String userId;
  final String searchQuery;
  const ExploreQuotesGrid({
    super.key,
    required this.userId,
    required this.searchQuery,
  });

  @override
  Widget build(BuildContext context) {
    final List<Color> cardColors = [
      const Color(0xFF8B5CF6),
      const Color(0xFFF472B6),
      const Color(0xFFFB923C),
      const Color(0xFF34D399),
      const Color(0xFF60A5FA),
    ];

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('quotes').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SliverToBoxAdapter(
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const SliverToBoxAdapter(
            child: Center(child: Text("No quotes found")),
          );
        }

        /// 🔥 FILTER LOGIC (Filters by Quote Text or Author)
        final allDocs = snapshot.data!.docs;
        final docs = allDocs.where((doc) {
          final text = (doc['text'] ?? '').toString().toLowerCase();
          final author = (doc['author'] ?? '').toString().toLowerCase();
          return text.contains(searchQuery) || author.contains(searchQuery);
        }).toList();

        if (docs.isEmpty) {
          return const SliverToBoxAdapter(
            child: Center(
              child: Padding(
                padding: EdgeInsets.only(top: 40),
                child: Text("No matches found 🔍"),
              ),
            ),
          );
        }

        return SliverMasonryGrid.count(
          crossAxisCount: 2,
          mainAxisSpacing: 20,
          crossAxisSpacing: 16,
          itemBuilder: (context, index) {
            final quote = docs[index].data() as Map<String, dynamic>;
            final quoteId = docs[index].id;
            final Color themeColor = cardColors[index % cardColors.length];

            return GestureDetector(
                onTap: null,
              child: StreamBuilder<DocumentSnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('users')
                    .doc(userId)
                    .collection('favorites')
                    .doc(quoteId)
                    .snapshots(),
                builder: (context, favSnapshot) {
                  final isFavorited = favSnapshot.data?.exists ?? false;

                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// QUOTE AREA (Extra Vertical Padding for Pinterest look)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 24),
                          decoration: BoxDecoration(
                            color: themeColor.withOpacity(0.1),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                            ),
                          ),
                          child: Text(
                            quote['text'] ?? '',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: themeColor.withOpacity(0.8),
                              height: 1.5,
                            ),
                          ),
                        ),

                        /// INFO & ACTIONS
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "— ${quote['author'] ?? 'Unknown'}",
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.black54,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),

                              // Stagger the cards slightly based on index
                              SizedBox(height: index.isEven ? 10 : 4),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  /// ❤️ FAVORITE BUTTON
                                  GestureDetector(
                                    onTap: () async {
                                      final favRef = FirebaseFirestore.instance
                                          .collection('users')
                                          .doc(userId)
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
                                    child: Icon(
                                      isFavorited
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      size: 20,
                                      color: isFavorited
                                          ? const Color(0xFF8B5CF6)
                                          : Colors.grey,
                                    ),
                                  ),

                                  /// 📤 PROFESSIONAL SHARE BUTTON
                                  IconButton(
                                    icon: const Icon(Icons.share,
                                        size: 18, color: Colors.grey),
                                    onPressed: () {
                                      final String shareMessage =
                                          '“${quote['text']}”\n\n'
                                          '— ${quote['author'] ?? 'Unknown'}\n\n'
                                          '________________________\n'
                                          '✨ Shared via QuoteSpark';

                                      Share.share(
                                        shareMessage,
                                        subject: 'Inspiration from QuoteSpark',
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          },
          childCount: docs.length,
        );
      },
    );
  }
}