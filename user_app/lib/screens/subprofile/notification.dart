import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Shared Brand Colors
    const Color wineRed = Color(0xFF640D14);
    const Color creamBg = Color(0xFFfffaed);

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
          'NOTIFICATIONS',
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 10),
        physics: const BouncingScrollPhysics(),
        children: [
          _buildNotificationItem(
            icon: Icons.wine_bar,
            title: 'Your order has arrived',
            description:
                'The Estate Cabernet 2018 you ordered is now ready for pickup at our local cellar.',
            time: '30m',
            wineRed: wineRed,
          ),
          _buildNotificationItem(
            icon: Icons.payments_outlined,
            title: 'Payment verified',
            description:
                'Thank you! Your transaction for the "Collection Bundle" was successfully processed.',
            time: '1d',
            wineRed: wineRed,
          ),
          _buildNotificationItem(
            icon: Icons.local_offer_outlined,
            title: 'New promo just for you!',
            description:
                'Enjoy 15% off on all Merlot bottles this weekend. Use code: VINTAGE15.',
            time: '2d',
            wineRed: wineRed,
          ),
          _buildNotificationItem(
            icon: Icons.rate_review_outlined,
            title: 'Tell us your thoughts',
            description:
                'How was the 2015 Syrah? Share your tasting notes and earn loyalty points.',
            time: '2d',
            wineRed: wineRed,
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem({
    required IconData icon,
    required String title,
    required String description,
    required String time,
    required Color wineRed,
    bool isLast = false,
  }) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon Background with Wine Red tint
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: wineRed.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: wineRed, size: 24),
                ),
                const SizedBox(width: 15),

                // Content Section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2D2D2D),
                              ),
                            ),
                          ),
                          Text(
                            time,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
