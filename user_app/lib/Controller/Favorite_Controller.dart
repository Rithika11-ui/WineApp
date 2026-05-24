import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_app/Controller/Product_Controller.dart';
class FavoriteController extends GetxController {
  var favItems = <Product>[].obs; 

  var badgeCount = 0.obs;

  void toggleFavorite(Product product) {
    int index = favItems.indexWhere((item) => item.id == product.id);

    if (index != -1) {
      favItems.removeAt(index);
      Get.snackbar(
        'Removed',
        '${product.name} removed from favorites',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 1),
      );
    } else {
      favItems.add(product);
      badgeCount.value++;
      Get.snackbar(
        'Added',
        '${product.name} added to favorites',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 1),
      );
    }
  }

  void clearBadge() {
    badgeCount.value = 0;
  }

  bool isFavorite(String productId) {
    return favItems.any((item) => item.id == productId);
  }
}
