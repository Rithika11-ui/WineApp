import 'package:cloud_firestore/cloud_firestore.dart';

class CouponModel {
  String couponId;
  String code;
  double discountPercent;
  int totalUsage;
  int remainingUsage;
  String? startDate;
  int? dateCount;
  bool isActive;
  DateTime createdAt;

  CouponModel({
    required this.couponId,
    required this.code,
    required this.discountPercent,
    required this.totalUsage,
    required this.remainingUsage,
    this.startDate,
    this.dateCount,
    required this.isActive,
    required this.createdAt,
  });

  factory CouponModel.fromJson(Map<String, dynamic> json, String id) {
    return CouponModel(
      couponId: id,
      code: json['code'] ?? '',
      discountPercent: (json['discount'] ?? 0).toDouble(),
      totalUsage: json['totalUsage'] is int
          ? json['totalUsage']
          : int.tryParse(json['totalUsage']?.toString() ?? '0') ?? 0,
      remainingUsage: json['remainingUsage'] is int
          ? json['remainingUsage']
          : int.tryParse(json['remainingUsage']?.toString() ?? '0') ?? 0,
      startDate: json['startDate'],
      dateCount: json['dateCount'] != null
          ? (json['dateCount'] is int
                ? json['dateCount']
                : int.tryParse(json['dateCount'].toString()))
          : null,
      isActive: json['isActive'] ?? true,
      createdAt: json['createdAt'] != null
          ? (json['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }
}
