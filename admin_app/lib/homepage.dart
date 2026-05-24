import 'package:admin_app/Controller/DashBoadController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminHomepage extends StatelessWidget {
  const AdminHomepage({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize Dashboard Controller
    final dashboardController = Get.find<DashboardController>();

    // Brand Identity Colors
    final Color wineRed = const Color(0xFF640D14);
    final Color charcoal = const Color(0xFF2D2D2D);
    final Color creamBg = const Color(0xFFfffaed);

    final actions = [
      {'label': 'Add Product', 'icon': Icons.add, 'isPrimary': true},
      {
        'label': 'View Orders',
        'icon': Icons.shopping_bag_outlined,
        'isPrimary': false,
      },
      {'label': 'Analytics', 'icon': Icons.bar_chart, 'isPrimary': false},
      {
        'label': 'Inventory',
        'icon': Icons.inventory_2_outlined,
        'isPrimary': false,
      },
    ];

    final activities = [
      {
        'icon': Icons.shopping_cart_outlined,
        'title': 'New order received',
        'time': '5 minutes ago',
      },
      {
        'icon': Icons.inventory_2_outlined,
        'title': 'Low stock alert',
        'time': '1 hour ago',
      },
      {
        'icon': Icons.person_add_outlined,
        'title': 'New user registered',
        'time': '2 hours ago',
      },
      {
        'icon': Icons.local_shipping_outlined,
        'title': 'Order shipped',
        'time': '3 hours ago',
      },
    ];

    return Scaffold(
      backgroundColor: creamBg,
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 70,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.wine_bar, color: wineRed, size: 25),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "CAVAS WINE",
              style: TextStyle(
                color: charcoal,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                fontSize: 16,
              ),
            ),
            const Text(
              "Admin Dashboard",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 10,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.notifications_outlined,
              color: charcoal,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Container(
            margin: const EdgeInsets.only(right: 20),
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: wineRed, shape: BoxShape.circle),
            child: const Center(
              child: Text(
                "AD",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (dashboardController.isLoading.value) {
          return Center(child: CircularProgressIndicator(color: wineRed));
        }

        final stats = [
          {
            'label': 'Total Revenue',
            'value': dashboardController.formatMoney(
              dashboardController.totalRevenue.value,
            ),
            'change': '+12.5%',
            'icon': Icons.attach_money,
          },
          {
            'label': 'Total Orders',
            'value': '${dashboardController.totalOrders.value}',
            'change': '+8.2%',
            'icon': Icons.shopping_bag_outlined,
          },
          {
            'label': 'Total Products',
            'value': '${dashboardController.totalProducts.value}',
            'change': '+5',
            'icon': Icons.wine_bar,
          },
          {
            'label': 'Active Users',
            'value': '${dashboardController.totalUsers.value}',
            'change': '+18.7%',
            'icon': Icons.people_outline,
          },
        ];

        return RefreshIndicator(
          onRefresh: () => dashboardController.loadAllData(),
          color: wineRed,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),

                  // Welcome Section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Welcome back, Admin",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: charcoal,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        "Here's what's happening with your store today",
                        style: TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Search Bar
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        icon: Icon(Icons.search, color: Colors.grey),
                        hintText: "Search orders, products...",
                        hintStyle: TextStyle(fontSize: 14),
                        border: InputBorder.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Stats Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          childAspectRatio: 1.1,
                        ),
                    itemCount: stats.length,
                    itemBuilder: (context, index) {
                      final stat = stats[index];
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  stat['label'] as String,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: wineRed.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    stat['icon'] as IconData,
                                    color: wineRed,
                                    size: 18,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Text(
                              stat['value'] as String,
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: charcoal,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              stat['change'] as String,
                              style: const TextStyle(
                                color: Color(0xFF10B981),
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Quick Actions",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: actions.map((action) {
                          final isPrimary = action['isPrimary'] as bool;
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: isPrimary ? wineRed : Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.03),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  action['icon'] as IconData,
                                  color: isPrimary ? Colors.white : charcoal,
                                  size: 16,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  action['label'] as String,
                                  style: TextStyle(
                                    color: isPrimary ? Colors.white : charcoal,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "Recent Orders",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "See All",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // ✅ Recent Orders from Firebase
                  dashboardController.recentOrders.isEmpty
                      ? Container(
                          padding: const EdgeInsets.all(40),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Center(
                            child: Column(
                              children: [
                                Icon(
                                  Icons.shopping_bag_outlined,
                                  size: 50,
                                  color: Colors.grey.withOpacity(0.3),
                                ),
                                const SizedBox(height: 10),
                                const Text(
                                  "No recent orders",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                        )
                      : Column(
                          children: dashboardController.recentOrders.map((
                            order,
                          ) {
                            return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.02),
                                    blurRadius: 10,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            '#${order['id'].toString().substring(0, 8)}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              color: charcoal,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            "• ${order['time']}",
                                            style: const TextStyle(
                                              fontSize: 10,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: (order['statusColor'] as Color)
                                              .withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Text(
                                          order['status'] as String,
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                            color:
                                                order['statusColor'] as Color,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    order['customer'] as String,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: charcoal,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          order['product'] as String,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        order['amount'] as String,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: wineRed,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "Top Products",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "See All",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // Top Products - Static for now
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildProductRow(
                          'Château Margaux',
                          45,
                          '\$20,250',
                          '+15%',
                          wineRed,
                          creamBg,
                          charcoal,
                        ),
                        const SizedBox(height: 20),
                        _buildProductRow(
                          'Cloudy Bay',
                          78,
                          '\$6,630',
                          '+23%',
                          wineRed,
                          creamBg,
                          charcoal,
                        ),
                        const SizedBox(height: 20),
                        _buildProductRow(
                          'Whispering Angel',
                          92,
                          '\$4,140',
                          '+31%',
                          wineRed,
                          creamBg,
                          charcoal,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Section Header - Activity Feed
                  const Text(
                    "Activity Feed",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  // Activity Feed
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: activities.map((activity) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: creamBg,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  activity['icon'] as IconData,
                                  size: 16,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      activity['title'] as String,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: charcoal,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      activity['time'] as String,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Signature Footer
                  Center(
                    child: Column(
                      children: [
                        Opacity(
                          opacity: 0.5,
                          child: Icon(
                            Icons.wine_bar,
                            color: charcoal,
                            size: 35,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "CURATED BY CAVAS • EST 1924",
                          style: TextStyle(
                            fontSize: 10,
                            letterSpacing: 3,
                            color: charcoal.withOpacity(0.4),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  // Helper widget for product row
  Widget _buildProductRow(
    String name,
    int sales,
    String revenue,
    String trend,
    Color wineRed,
    Color creamBg,
    Color charcoal,
  ) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              name,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: charcoal,
              ),
            ),
            Text(
              trend,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF10B981),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "$sales sales",
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
            Text(
              revenue,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: wineRed,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: sales / 100,
            backgroundColor: creamBg,
            color: wineRed,
            minHeight: 6,
          ),
        ),
      ],
    );
  }
}
