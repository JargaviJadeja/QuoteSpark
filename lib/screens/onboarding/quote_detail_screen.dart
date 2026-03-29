import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class QuoteDetailScreen extends StatelessWidget {
  final String quote;
  final String author;
  final String category;
  final String quoteId;

  const QuoteDetailScreen({
    super.key,
    required this.quote,
    required this.author,
    required this.category,
    required this.quoteId,
  });

  String getBackgroundImage() {
    switch (category) {
      case "Self-esteem":
        return "assets/images/self_esteem.jpeg";

      case "Healing":
        return "assets/images/healing.jpg";

      case "Confidence":
        return "assets/images/confidence.png";

      case "Relationships":
        return "assets/images/relationship.png";

      case "Spirituality":
        return "assets/images/spirituality.jpg";

      case "Goal achievement":
        return "assets/images/goals.jpg";

      case "All":
        return "assets/images/default.jpg";

      default:
        return "assets/images/default.jpg";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          /// Background Image
          SizedBox.expand(
            child: Image.asset(
              getBackgroundImage(),
              fit: BoxFit.cover,
            ),
          ),

          /// Dark Overlay
          Container(
            color: Colors.black.withOpacity(0.5),
          ),

          /// Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),

                  const Spacer(),

                  Text(
                    '"$quote"',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 26,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "- $author",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                      fontStyle: FontStyle.italic,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Chip(
                    label: Text(category),
                    backgroundColor: Colors.white.withOpacity(0.3),
                  ),

                  const Spacer(),

                  /// Favorite Button
                  StreamBuilder<DocumentSnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('users')
                        .doc('demoUser')
                        .collection('favorites')
                        .doc(quoteId)
                        .snapshots(),
                    builder: (context, snapshot) {
                      final isFavorited = snapshot.data?.exists ?? false;

                      return IconButton(
                        iconSize: 32,
                        icon: Icon(
                          isFavorited
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: Colors.white,
                        ),
                        onPressed: () async {
                          final favRef = FirebaseFirestore.instance
                              .collection('users')
                              .doc('demoUser')
                              .collection('favorites')
                              .doc(quoteId);

                          if (isFavorited) {
                            await favRef.delete();
                          } else {
                            await favRef.set({
                              'text': quote,
                              'author': author,
                              'topic': category,
                              'timestamp':
                              FieldValue.serverTimestamp(),
                            });
                          }
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}