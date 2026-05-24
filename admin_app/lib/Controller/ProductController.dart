import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:admin_app/models/ProductModels.dart';

class Productcontroller extends GetxController {
  var products = <Product>[].obs;
  var isLoading = false.obs;

  // Text Controllers
  final name = TextEditingController();
  final price = TextEditingController();
  final desc = TextEditingController();
  final categoryId = TextEditingController();
  final discount = TextEditingController();
  final image = TextEditingController(); // This will store your pasted URL link
  final quantity = TextEditingController();
  final status = TextEditingController();
  final rating = TextEditingController();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  void fetchProducts() {
    _db
        .collection('products')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen((snapshot) {
          products.value = snapshot.docs.map((doc) {
            return Product.fromJson(doc.data(), doc.id);
          }).toList();
        });
  }

  // ✅ ADD PRODUCT (Using URL only - No Local Upload)
  Future<void> addProduct() async {
    try {
      if (image.text.trim().isEmpty) {
        Get.snackbar(
          "Error",
          "Please paste an image URL link first",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      isLoading.value = true;

      await _db.collection('products').add({
        'name': name.text.trim(),
        // FIX: Ensures price is saved as a number in Firestore
        'price': double.tryParse(price.text) ?? 0.0,
        'description': desc.text.trim(),
        'categoryid': categoryId.text.trim(),
        'discountPrice': double.tryParse(discount.text) ?? 0.0,
        'image': image.text.trim(), // Saving the link string
        'quantity': int.tryParse(quantity.text) ?? 1,
        'status': '',
        'rating': double.tryParse(rating.text) ?? 5.0,
        'createdAt': FieldValue.serverTimestamp(),
      });

      _clearFields();
      Get.back();
      Get.snackbar(
        "Success",
        "Product added with URL link",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProduct(String productId) async {
    try {
      isLoading.value = true;
      await _db.collection('products').doc(productId).update({
        'name': name.text.trim(),
        'price': double.tryParse(price.text) ?? 0.0,
        'description': desc.text.trim(),
        'categoryid': categoryId.text.trim(),
        'discountPrice': double.tryParse(discount.text) ?? 0.0,
        'image': image.text.trim(),
        'quantity': int.tryParse(quantity.text) ?? 1,
        'status': status.text.trim(),
        'rating': double.tryParse(rating.text) ?? 5.0,
      });

      Get.back();
      Get.snackbar(
        "Success",
        "Product updated!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      _clearFields();
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteProduct(String productId) async {
    try {
      await _db.collection('products').doc(productId).delete();
      Get.snackbar("Deleted", "Product removed");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void prepareEditForm(Product product) {
    name.text = product.name;
    price.text = product.price.toString();
    desc.text = product.description;
    categoryId.text = product.categoryid.toString();
    discount.text = product.dicountPrice.toString();
    image.text = product.image;
    quantity.text = product.quantity.toString();
    status.text = product.status;
    rating.text = product.rating.toString();
  }

  void _clearFields() {
    name.clear();
    price.clear();
    desc.clear();
    categoryId.clear();
    discount.clear();
    image.clear();
    quantity.clear();
    status.clear();
    rating.clear();
  }

  @override
  void onClose() {
    name.dispose();
    price.dispose();
    desc.dispose();
    categoryId.dispose();
    discount.dispose();
    image.dispose();
    quantity.dispose();
    super.onClose();
  }
}
