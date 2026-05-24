import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Product {
  final String productId, name, image;
  final double price;
  final int quantity;
  Product({
    required this.productId,
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
  });
}

class PaymentSheetController extends GetxController {
  var selectedMethod = "Cash".obs;
  var agreeToTerms = false.obs;
  var discountAmount = 0.0.obs;
  var appliedCouponCode = ''.obs;

  final double deliveryFee = 3.00;

  final locationController = TextEditingController();
  final phoneController = TextEditingController();
  final cardNumberController = TextEditingController();
  final cvvController = TextEditingController();
  final couponController = TextEditingController();

  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  bool get needsCardInfo =>
      selectedMethod.value == "Visa" || selectedMethod.value == "Master";

  // Apply Coupon Logic
  Future<void> applyCoupon(double subtotal) async {
    String inputCode = couponController.text.trim();

    try {
      var query = await _firestore
          .collection('coupons')
          .where('code', isEqualTo: inputCode)
          .limit(1)
          .get();

      if (query.docs.isEmpty) {
        discountAmount.value = 0.0;
        Get.snackbar("Error", "Invalid coupon");
        return;
      }

      var doc = query.docs.first;
      var data = doc.data();

      if (!(data['isActive'] ?? false)) {
        Get.snackbar("Error", "This coupon is currently inactive");
        return;
      }

      double discountPercent = (data['discountPercent'] ?? 0).toDouble();
      discountAmount.value = subtotal * (discountPercent / 100);
      appliedCouponCode.value = doc.id;

      Get.snackbar("Success", "$discountPercent% discount applied!");
    } catch (e) {
      Get.snackbar("Error", "Coupon check failed");
    }
  }

  // Process Order Logic
  Future<void> processOrder({
    required double subtotal,
    required List<dynamic> cartItems,
  }) async {
    if (locationController.text.isEmpty || phoneController.text.isEmpty) {
      Get.snackbar("Error", "Location and Phone are required");
      return;
    }
    if (needsCardInfo && (cardNumberController.text.length < 16)) {
      Get.snackbar("Error", "Invalid Card Details");
      return;
    }
    if (!agreeToTerms.value) {
      Get.snackbar("Error", "Please agree to Terms & Conditions");
      return;
    }

    try {
      String? uid = _auth.currentUser?.uid;
      if (uid == null) {
        Get.snackbar("Error", "User not authenticated");
        return;
      }

      double finalTotal = subtotal + deliveryFee - discountAmount.value;

      List<Map<String, dynamic>> itemsList = cartItems
          .map(
            (item) => {
              'name': item.name,
              'price': item.price,
              'quantity': item.quantity,
              'productId': item.productId ?? '',
            },
          )
          .toList();

      DocumentReference orderRef = await _firestore.collection('orders').add({
        'userId': uid,
        'customerName': _auth.currentUser?.displayName ?? "User",
        'productName': itemsList.first['name'],
        'items': itemsList,
        'amount': finalTotal,
        'status': 'pending',
        'address': locationController.text.trim(),
        'phoneNumber': phoneController.text.trim(),
        'paymentMethod': selectedMethod.value,
        'createdAt': FieldValue.serverTimestamp(),
      });

      await orderRef.update({'orderId': orderRef.id});

      if (appliedCouponCode.value.isNotEmpty) {
        await _firestore
            .collection('coupons')
            .doc(appliedCouponCode.value)
            .update({'remainingUsage': FieldValue.increment(-1)});
      }

      cartItems.clear();

      _resetForm();
      Get.back();
      Get.snackbar(
        "Order Success ✓",
        "Thank you for your purchase",
        backgroundColor: const Color(0xFF640D14),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar("Error", "Order failed: $e");
    }
  }

  void _resetForm() {
    locationController.clear();
    phoneController.clear();
    cardNumberController.clear();
    cvvController.clear();
    couponController.clear();
    discountAmount.value = 0.0;
    appliedCouponCode.value = '';
    agreeToTerms.value = false;
  }
}
