import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quotesparkv2/screens/onboarding/settings_screen.dart';
import 'dashboard_screen.dart';
import 'explore_screen.dart';
import 'favorites_screen.dart';
import 'quote_detail_screen.dart';
import 'package:share_plus/share_plus.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  static const List<Map<String, dynamic>> categories = [
    {'name': 'Self-esteem', 'color': Color(0xFF42A5F5), 'icon': Icons.emoji_emotions},
    {'name': 'Relationships', 'color': Color(0xFFF03535), 'icon': Icons.favorite},
    {'name': 'Healing', 'color': Color(0xFF5EF035), 'icon': Icons.healing},
    {'name': 'Confidence', 'color': Color(0xFFAB47BC), 'icon': Icons.thumb_up},
    {'name': 'Spirituality', 'color': Color(0xFF26A69A), 'icon': Icons.self_improvement},
    {'name': 'Goal achievement', 'color': Color(0xFF7E57C2), 'icon': Icons.emoji_events},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F7FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Choose Your Energy',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900, // Extra bold
            color: Color(0xFF0F172A),     // Deep navy/slate color
            letterSpacing: -0.5,         // Optional: tightens the text for a "premium" look
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 24),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.5,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuotesListView(
                      category: category['name'],      // required
                      categoryColor: category['color'], // new required
                      categoryIcon: category['icon'],   // new required
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: HSLColor.fromColor(category['color'])
                      .withLightness(0.9) // lighter fill
                      .toColor(),
                  borderRadius: BorderRadius.circular(30), // rounded corners
                  border: Border.all(
                    color: category['color'], // original color border
                    width: 3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15), // subtle shadow
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(category['icon'], size: 40, color: category['color']),
                    const SizedBox(height: 10),
                    Text(
                      category['name'],
                      style: TextStyle(
                        color: category['color'],
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF8B5CF6),
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            label: "Explore",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded),
            label: "Categories",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favorites",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: "Settings",
          ),
        ],
        currentIndex: 2, // Set the selected index (2 = Categories)
        onTap: (index) {
          // Handle navigation based on index
          switch (index) {
            case 0:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const DashboardScreen(userId: 'userId',),
                ),
              );
              break;
            case 1:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const ExploreScreen(userId: 'userId',),
                ),
              );
              break;
            case 2:
              break;
            case 3:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritesScreen(userId: 'userId',),
                ),
              );
              break;
            case 4:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsScreen(userId: 'UserId',),
                ),
              );


              break;
          }
        },
      ),
    );
  }
}

/// Quotes list for a category
class QuotesListView extends StatelessWidget {
  final String category;
  final Color categoryColor;     // add this
  final IconData categoryIcon;
  const QuotesListView({
    super.key,
    required this.category,
    required this.categoryColor,
    required this.categoryIcon,
  });


  @override
  Widget build(BuildContext context) {
    Query query = FirebaseFirestore.instance.collection('quotes');

    if (category != "All") {
      query = query.where('topic', isEqualTo: category);
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: categoryColor, // use category color
        centerTitle: false,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Icon(categoryIcon, color: Colors.white),  // category icon
            const SizedBox(width: 10),
            Text(
              category,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
          ],
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: query.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF8B5CF6),
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("No quotes available in this category"),
            );
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final quote = docs[index].data() as Map<String, dynamic>;
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => QuoteDetailScreen(
                        quote: quote['text'] ?? '',
                        author: quote['author'] ?? 'Unknown',
                        category: quote['topic'] ?? '',
                        quoteId: docs[index].id,
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: categoryColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        quote['text'] ?? '',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Color(0xFF1B2A4E),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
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
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}