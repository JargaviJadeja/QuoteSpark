import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class InspireMeScreen extends StatefulWidget {
  const InspireMeScreen({Key? key}) : super(key: key);

  @override
  State<InspireMeScreen> createState() => _InspireMeScreenState();
}

class _InspireMeScreenState extends State<InspireMeScreen> {
  Map<String, dynamic>? dailyQuote;

  @override
  void initState() {
    super.initState();
    loadDailyQuote();
  }

  Future<void> loadDailyQuote() async {
    final snapshot =
    await FirebaseFirestore.instance.collection('quotes').get();

    final quotes = snapshot.docs;

    if (quotes.isEmpty) return;

    final today = DateTime.now();
    final seed = today.year + today.month + today.day;

    final index = seed % quotes.length;

    setState(() {
      dailyQuote = quotes[index].data();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (dailyQuote == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Daily Quote")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              dailyQuote!['text'],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "- ${dailyQuote!['author']}",
              style: const TextStyle(
                fontSize: 18,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}