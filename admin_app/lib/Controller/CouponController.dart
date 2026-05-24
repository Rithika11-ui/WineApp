import 'package:admin_app/models/Coupon_Models.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Couponcontroller extends GetxController {
  var coupon = <CouponModel>[].obs;
  var isLoading = false.obs;
  var isActive = false.obs;

  final couponId = TextEditingController();
  final code = TextEditingController();
  final discountPercent = TextEditingController();
  final startDate = TextEditingController();
  final dateCount = TextEditingController();
  final totalUsage = TextEditingController();
  final remainingUsage = TextEditingController();
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  void onInit() {
    super.onInit();
    fetchCoupons();
  }

  void fetchCoupons() {
    _db
        .collection('coupons')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen((snapshot) {
          coupon.value = snapshot.docs.map((doc) {
            return CouponModel.fromJson(doc.data(), doc.id);
          }).toList();
        });
  }

  Future<void> addCoupon() async {
    if (code.text.isEmpty ||
        discountPercent.text.isEmpty ||
        totalUsage.text.isEmpty) {
      Get.snackbar("Error", "ALL Fields are Required.");
      return; // ✅ ADDED
    }

    try {
      isLoading.value = true;
      int? total = int.tryParse(totalUsage.text);

      final normalizedCode = code.text.trim().toUpperCase();

      await _db.collection('coupons').doc(normalizedCode).set({
        'code': normalizedCode,
        'discount': double.tryParse(discountPercent.text),
        'totalUsage': total,
        'remainingUsage': total,
        'startDate': startDate.text,
        'dateCount': int.tryParse(dateCount.text),
        'isActive': isActive.value,
        'createdAt': FieldValue.serverTimestamp(),
      });

      _clearFields();
      Get.back();
      Get.snackbar(
        "Success",
        "Coupon created!",
        backgroundColor: Colors.green,
        colorText: Colors.white, // ✅ ADDED
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateCoupon(String docId) async {
    try {
      isLoading.value = true;
      await _db.collection('coupons').doc(docId).update({
        'code': code.text.trim().toUpperCase(),
        'discount': double.tryParse(discountPercent.text),
        'totalUsage': int.tryParse(totalUsage.text),
        'remainingUsage': int.parse(remainingUsage.text),
        'isActive': isActive.value,
      });

      Get.back();
      Get.snackbar(
        "Success",
        "Coupon updated",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString(), backgroundColor: Colors.redAccent);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteCoupon(String docId) async {
    try {
      await _db.collection('coupons').doc(docId).delete();
      Get.snackbar(
        "Deleted",
        "Coupon removed",
        backgroundColor: const Color(0xFF640D14),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void _clearFields() {
    code.clear();
    discountPercent.clear();
    startDate.clear();
    dateCount.clear();
    isActive.value = true;
    remainingUsage.clear();
  }
}
