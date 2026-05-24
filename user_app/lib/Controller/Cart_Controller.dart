// ignore: file_names
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CartItem {
  final String productId;
  String name;
  double price;
  String image;
  int quantity;
  double discountPrice;
  String status;

  CartItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.image,
    this.quantity = 1,
    required this.discountPrice,
    required this.status,
  });
}

class CartController extends GetxController {
  // Cart
  var cartItems = <CartItem>[].obs;

  // Payment
  var selectedMethod = "Cash".obs;
  var agreeToTerms = false.obs;
  var discountAmount = 0.0.obs;
  final double deliveryFee = 3.00;

  // Controllers
  final locationController = TextEditingController();
  final phoneController = TextEditingController();
  final cardNumberController = TextEditingController();
  final cvvController = TextEditingController();
  final couponController = TextEditingController();

  // Coupon
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance; // ← ADD THIS
  var appliedCouponCode = ''.obs;

  // Total Price
  double get totalPrice => cartItems.fold(0.0, (sum, item) {
    return sum + (item.price * item.quantity);
  });

  bool get needsCardInfo =>
      selectedMethod.value == "Visa" || selectedMethod.value == "Master";

  // Add to Cart
  void addToCart(CartItem item) {
    int index = cartItems.indexWhere((e) => e.name == item.name);
    if (index != -1) {
      cartItems[index].quantity++;
      cartItems.refresh();
    } else {
      cartItems.add(item);
    }
  }

  // Remove Item
  void removeItem(int index) {
    cartItems.removeAt(index);
  }

  // Update Quantity
  void updateQuantity(int index, bool increase) {
    if (increase) {
      cartItems[index].quantity++;
    } else if (cartItems[index].quantity > 1) {
      cartItems[index].quantity--;
    }
    cartItems.refresh();
  }

  // Apply Coupon
  Future<void> applyCoupon(double subtotal) async {
    String code = couponController.text.toUpperCase().trim();

    if (code.isEmpty) {
      Get.snackbar("Error", "Enter coupon code");
      return;
    }

    try {
      var doc = await _firestore.collection('coupons').doc(code).get();

      if (!doc.exists) {
        Get.snackbar("Error", "Invalid coupon");
        return;
      }

      var data = doc.data()!;
      bool isActive = data['isActive'] ?? false;
      int remaining = data['remainingUsage'] ?? 0;
      double discount = data['discount'] is String
          ? double.parse(data['discount'])
          : (data['discount'] ?? 0).toDouble();

      if (!isActive || remaining <= 0) {
        Get.snackbar("Error", "Coupon expired");
        return;
      }

      discountAmount.value = subtotal * (discount / 100);
      appliedCouponCode.value = code;

      Get.snackbar(
        "Success ✓",
        "$discount% discount applied!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar("Error", "Failed to apply");
    }
  }

  // Process Order - SAVE TO FIREBASE
  Future<void> processOrder(double subtotal) async {
    // Validation
    if (locationController.text.isEmpty || phoneController.text.isEmpty) {
      Get.snackbar("Error", "Enter location and phone");
      return;
    }

    if (needsCardInfo &&
        (cardNumberController.text.length < 16 ||
            cvvController.text.length < 3)) {
      Get.snackbar("Error", "Invalid card details");
      return;
    }

    if (!agreeToTerms.value) {
      Get.snackbar("Error", "Agree to terms");
      return;
    }

    if (cartItems.isEmpty) {
      Get.snackbar("Error", "Your cart is empty");
      return;
    }

    try {
      // Get current user
      String? userId = _auth.currentUser?.uid;
      if (userId == null) {
        Get.snackbar("Error", "Please login first");
        return;
      }

      // Validate product stock and status before placing order
      for (final item in cartItems) {
        final productDoc = await _firestore
            .collection('products')
            .doc(item.productId)
            .get();

        if (!productDoc.exists) {
          Get.snackbar("Error", "Product ${item.name} is no longer available");
          return;
        }

        final data = productDoc.data() ?? {};
        final int currentQty =
            int.tryParse((data['quantity'] ?? 0).toString()) ?? 0;
        final String productStatus = (data['status'] ?? '').toString();

        if (currentQty < item.quantity) {
          Get.snackbar(
            "Stock issue",
            "${item.name} has only $currentQty item(s) left",
          );
          return;
        }

        if (productStatus.toLowerCase() == 'inactive') {
          Get.snackbar("Unavailable", "${item.name} is inactive");
          return;
        }
      }

      // Convert cart items to Firebase format
      List<Map<String, dynamic>> items = cartItems.map((item) {
        return {
          'productId': item.productId,
          'name': item.name,
          'price': item.price,
          'image': item.image,
          'quantity': item.quantity,
          'status': item.status,
          'discountPrice': item.discountPrice,
        };
      }).toList();

      double finalTotal = subtotal + deliveryFee - discountAmount.value;

      // Save order to Firebase
      DocumentReference orderRef = await _firestore.collection('orders').add({
        'userId': userId,
        'items': items,
        'total': finalTotal,
        'status': 'pending',
        'address': locationController.text.trim(),
        'phoneNumber': phoneController.text.trim(),
        'paymentMethod': selectedMethod.value,
        'discountApplied': discountAmount.value,
        'deliveryFee': deliveryFee,
        'createdAt': FieldValue.serverTimestamp(),
      });

      // Update with orderId
      await orderRef.update({'orderId': orderRef.id});

      // Decrease stock for ordered products
      for (final item in cartItems) {
        await _firestore.collection('products').doc(item.productId).update({
          'quantity': FieldValue.increment(-item.quantity),
        });
      }

      // Decrease coupon usage safely
      if (appliedCouponCode.value.isNotEmpty) {
        final couponRef = _firestore
            .collection('coupons')
            .doc(appliedCouponCode.value);

        await _firestore.runTransaction((transaction) async {
          final couponSnap = await transaction.get(couponRef);
          if (!couponSnap.exists) return;

          final couponData = couponSnap.data() ?? {};
          final int remaining =
              int.tryParse((couponData['remainingUsage'] ?? 0).toString()) ?? 0;
          if (remaining > 0) {
            transaction.update(couponRef, {'remainingUsage': remaining - 1});
          }
        });
      }

      // Clear cart
      cartItems.clear();

      Get.back();
      Get.snackbar(
        "Order Successful ✓",
        "Total: \$${finalTotal.toStringAsFixed(2)}",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      _resetForm();
    } catch (e) {
      Get.snackbar("Error", "Failed to place order: $e");
    }
  }

  void _resetForm() {
    locationController.clear();
    phoneController.clear();
    cardNumberController.clear();
    cvvController.clear();
    couponController.clear();
    discountAmount.value = 0.0;
    agreeToTerms.value = false;
    appliedCouponCode.value = '';
  }

  @override
  void onClose() {
    locationController.dispose();
    phoneController.dispose();
    cardNumberController.dispose();
    cvvController.dispose();
    couponController.dispose();
    super.onClose();
  }
}
