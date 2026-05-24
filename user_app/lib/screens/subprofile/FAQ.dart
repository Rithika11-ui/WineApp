import 'package:flutter/material.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  int? expandedIndex;

  // Unified Brand Colors
  final Color wineRed = const Color(0xFF640D14);
  final Color creamBg = const Color(0xFFfffaed);

  final List<FaqItem> faqItems = [
    FaqItem(
      question: 'How do I create an account?',
      answer:
          'To create an account, tap on the "Sign Up" button on the home screen. Fill in your details including name, email, and password. Verify your email address and you\'re ready to start using the app.',
    ),
    FaqItem(
      question: 'How do I reset my password?',
      answer:
          'Go to the login screen and tap "Forgot Password". Enter your registered email address and we\'ll send you a password reset link. Follow the instructions in the email to create a new password.',
    ),
    FaqItem(
      question: 'Is my personal information secure?',
      answer:
          'Yes, we take your privacy seriously. All personal information is encrypted and stored securely. We never share your data with third parties without your consent.',
    ),
    FaqItem(
      question: 'What payment methods do you accept?',
      answer:
          'We accept various payment methods including credit/debit cards (Visa, Mastercard, Amex), PayPal, and mobile payment options. All transactions are secure and encrypted.',
    ),
    FaqItem(
      question: 'How do I contact customer support?',
      answer:
          'You can reach our sommelier support team by emailing support@wineapp.com. We typically respond within 24 hours on business days.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'HELP & FAQ',
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // --- SEARCH BAR SECTION ---
          Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search for help...',
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                  prefixIcon: Icon(Icons.search, color: wineRed, size: 20),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ),

          // --- FAQ LIST SECTION ---
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              physics: const BouncingScrollPhysics(),
              itemCount: faqItems.length,
              itemBuilder: (context, index) {
                final isExpanded = expandedIndex == index;
                final item = faqItems[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.02),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        onTap: () {
                          setState(() {
                            expandedIndex = isExpanded ? null : index;
                          });
                        },
                        title: Text(
                          item.question,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: isExpanded
                                ? wineRed
                                : const Color(0xFF2D2D2D),
                          ),
                        ),
                        trailing: Icon(
                          isExpanded ? Icons.remove : Icons.add,
                          color: isExpanded ? wineRed : Colors.grey,
                          size: 20,
                        ),
                      ),
                      if (isExpanded)
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 16,
                            right: 16,
                            bottom: 16,
                          ),
                          child: Text(
                            item.answer,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade600,
                              height: 1.5,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),

          // --- CONTACT SUPPORT SECTION ---
          Container(
            padding: const EdgeInsets.all(25),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Still have questions?',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.headset_mic_outlined, size: 20),
                      label: const Text(
                        'CONTACT SUPPORT',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.1,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: wineRed,
                        side: BorderSide(color: wineRed, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FaqItem {
  final String question;
  final String answer;
  FaqItem({required this.question, required this.answer});
}
