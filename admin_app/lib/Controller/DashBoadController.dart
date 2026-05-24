import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  
  var totalRevenue = 0.0.obs;
  var totalOrders = 0.obs;
  var totalProducts = 0.obs;
  var totalUsers = 0.obs;
  var isLoading = false.obs;


  var recentOrders = <Map<String, dynamic>>[].obs;
  var topProducts = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadAllData(); 
  }


  Future<void> loadAllData() async {
    isLoading.value = true;

    await loadRevenue();
    await loadOrders();
    await loadProducts();
    await loadUsers();
    await loadRecentOrders();

    isLoading.value = false;
  }

  Future<void> loadRevenue() async {
    try {
      final orders = await _db.collection('orders').get();
      double total = 0.0;

      for (var order in orders.docs) {
        final price = order.data()['total'] ?? 0;
        total += price.toDouble();
      }

      totalRevenue.value = total;
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> loadOrders() async {
    try {
      final orders = await _db.collection('orders').get();
      totalOrders.value = orders.docs.length;
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> loadProducts() async {
    try {
      final products = await _db.collection('products').get();
      totalProducts.value = products.docs.length;
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> loadUsers() async {
    try {
      final users = await _db.collection('users').get();
      totalUsers.value = users.docs.length;
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> loadRecentOrders() async {
    try {
      final orders = await _db
          .collection('orders')
          .orderBy('createdAt', descending: true)
          .limit(5)
          .get();

      recentOrders.value = orders.docs.map((order) {
        final data = order.data();

        return {
          'id': order.id,
          'customer': data['customerName'] ?? 'Guest',
          'product': data['productName'] ?? 'Product',
          'amount': '\$${data['total'] ?? 0}',
          'status': data['status'] ?? 'Pending',
          'time': getTimeAgo(data['createdAt']),
          'statusColor': getStatusColor(data['status'] ?? 'Pending'),
        };
      }).toList();
    } catch (e) {
      print('Error: $e');
    }
  }

  String getTimeAgo(dynamic timestamp) {
    if (timestamp == null) return 'Just now';

    final date = (timestamp as Timestamp).toDate();
    final diff = DateTime.now().difference(date);

    if (diff.inMinutes < 60) {
      return '${diff.inMinutes} min ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours} hours ago';
    } else {
      return '${diff.inDays} days ago';
    }
  }

  Color getStatusColor(String status) {
    if (status == 'Delivered') {
      return const Color(0xFF10B981); 
    } else if (status == 'Processing') {
      return const Color(0xFFF59E0B); 
    } else {
      return const Color(0xFFEF4444); 
    }
  }

  String formatMoney(double amount) {
    if (amount >= 1000) {
      return '\$${(amount / 1000).toStringAsFixed(1)}k';
    }
    return '\$${amount.toStringAsFixed(0)}';
  }
}
