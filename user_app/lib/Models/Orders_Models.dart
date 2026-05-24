import 'package:cloud_firestore/cloud_firestore.dart';

enum Orders { pending, shipped, delivery }

class OrdersModels {
  String orderId;
  String userId;
  double total;
  List<Map<String, dynamic>> items;
  String status;
  DateTime createdAt;
  String address;
  String phoneNumber;

  OrdersModels({
    required this.orderId,
    required this.userId,
    required this.items,
    required this.total,
    required this.status,
    required this.address,
    required this.phoneNumber,
    required this.createdAt,
  });

  factory OrdersModels.fromJson(Map<String, dynamic> json) {
    return OrdersModels(
      orderId: json['orderId'],
      userId: json['userId'],
      items: List<Map<String, dynamic>>.from(json['items']),
      total: (json['total'] as num).toDouble(),
      status: json['status'],
      address: json['address'],
      phoneNumber: json['phoneNumebr'],
      createdAt: (json['createdAt'] as Timestamp).toDate(),
    );
  }
}
