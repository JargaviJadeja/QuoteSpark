import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔙 HEADER
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 16),
              color: const Color(0xFFEDE9FE),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new,
                        color: Colors.black),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Privacy Policy",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            /// 📄 CONTENT
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [

                    Text(
                      "QuoteSpark Privacy Policy",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      "Your privacy is important to us. This Privacy Policy explains how QuoteSpark collects, uses, and protects your information.",
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF374151),
                        height: 1.5,
                      ),
                    ),

                    SizedBox(height: 20),

                    /// 🔹 DATA COLLECTION
                    Text(
                      "1. Information We Collect",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "We may collect the following information:\n\n"
                          "• Your name (to personalize your experience)\n"
                          "• Your selected topics (to show relevant quotes)\n"
                          "• Your favorite quotes\n",
                      style: TextStyle(height: 1.5),
                    ),

                    SizedBox(height: 20),

                    /// 🔹 USAGE
                    Text(
                      "2. How We Use Your Information",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "We use your information to:\n\n"
                          "• Personalize quotes based on your interests\n"
                          "• Improve user experience\n"
                          "• Save your preferences for future sessions\n",
                      style: TextStyle(height: 1.5),
                    ),

                    SizedBox(height: 20),

                    /// 🔹 STORAGE
                    Text(
                      "3. Data Storage",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Your data is securely stored using Firebase services. We take reasonable steps to protect your information.",
                      style: TextStyle(height: 1.5),
                    ),

                    SizedBox(height: 20),

                    /// 🔹 SHARING
                    Text(
                      "4. Data Sharing",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "We do not sell, trade, or share your personal information with third parties.",
                      style: TextStyle(height: 1.5),
                    ),

                    SizedBox(height: 20),

                    /// 🔹 USER CONTROL
                    Text(
                      "5. Your Control",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "You can update your preferences anytime within the app. You may also choose to stop using the app at any time.",
                      style: TextStyle(height: 1.5),
                    ),

                    SizedBox(height: 20),

                    /// 🔹 UPDATES
                    Text(
                      "6. Updates to Policy",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "We may update this Privacy Policy from time to time. Changes will be reflected within the app.",
                      style: TextStyle(height: 1.5),
                    ),

                    SizedBox(height: 30),

                    Center(
                      child: Text(
                        "Version 1.0.0",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),  //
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