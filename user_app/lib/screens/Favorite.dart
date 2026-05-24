import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_app/Controller/Cart_Controller.dart';
import 'package:user_app/Controller/Favorite_Controller.dart';
import 'package:user_app/screens/ProductDetails.dart';
import 'package:user_app/widgets/bottomNavbar.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final FavoriteController favController = Get.find();
    final CartController cartController = Get.find();

    final Color wineRed = const Color(0xFF640D14);
    final Color charcoal = const Color(0xFF2D2D2D);

    return Scaffold(
      backgroundColor: const Color(0xFFfffaed),
      appBar: AppBar(
        title: Text(
          "MY COLLECTION",
          style: TextStyle(
            color: charcoal,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Obx(() {
        if (favController.favItems.isEmpty) {
          return _buildEmptyState();
        }

        return Column(
          children: [
            // SCROLLABLE FAVORITES LIST
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                itemCount: favController.favItems.length,
                itemBuilder: (context, index) {
                  var wine = favController.favItems[index];

                  return GestureDetector(
                    onTap: () {
                      Get.to(() => DetailsPage(product: wine));
                    },
                    child: Container(
                      width: 150,
                      height: 170,
                      margin: const EdgeInsets.only(bottom: 15),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.02),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 95,
                            height: 135,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFBFBFB),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: wine.image.toString().startsWith('assets/')
                                  ? Image.asset(wine.image, fit: BoxFit.contain)
                                  : Image.network(
                                      wine.image,
                                      fit: BoxFit.contain,
                                      errorBuilder:
                                          (context, error, stackTrace) => Icon(
                                            Icons.wine_bar,
                                            size: 40,
                                            color: wineRed,
                                          ),
                                    ),
                            ),
                          ),
                          const SizedBox(width: 15),

                          // Product Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Status
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color:
                                        wine.status.toLowerCase() == "in stock"
                                        ? Colors.green.withOpacity(0.1)
                                        : Colors.red.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    wine.status,
                                    style: TextStyle(
                                      color:
                                          wine.status.toLowerCase() ==
                                              "in stock"
                                          ? Colors.green
                                          : Colors.red,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),

                                // Product Name
                                Text(
                                  wine.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: charcoal,
                                  ),
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 6),

                                // Rating
                                Row(
                                  children: [
                                    Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      wine.rating.toStringAsFixed(1),
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      wine.discountPrice.toStringAsFixed(2),
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        decoration: TextDecoration.lineThrough,
                                        decorationColor: Colors.grey,
                                        decorationThickness: 2.0,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),

                                // Price
                                Row(
                                  children: [
                                    Text(
                                      "\$${wine.price.toStringAsFixed(2)}",
                                      style: TextStyle(
                                        color: wineRed,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    if (wine.discountPrice > 0) ...[
                                      const SizedBox(width: 8),
                                      Text(
                                        "\$${wine.discountPrice.toStringAsFixed(2)}",
                                        style: TextStyle(
                                          color: Colors.grey[400],
                                          fontSize: 12,
                                          decoration:
                                              TextDecoration.lineThrough,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),

                          IconButton(
                            onPressed: () => favController.toggleFavorite(wine),
                            icon: Icon(
                              Icons.favorite,
                              color: wineRed,
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // BOTTOM CHECKOUT SECTION
            _buildCheckoutSection(favController, cartController, wineRed),
          ],
        );
      }),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.favorite_border, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 15),
          const Text(
            "Your collection is empty",
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Add items to your favorites",
            style: TextStyle(fontSize: 14, color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutSection(
    FavoriteController favCtrl,
    CartController cartCtrl,
    Color wineRed,
  ) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(35),
          topRight: Radius.circular(35),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Summary
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${favCtrl.favItems.length} items in collection",
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
                Obx(() {
                  double total = favCtrl.favItems.fold(
                    0.0,
                    (sum, item) => sum + item.price,
                  );
                  return Text(
                    "\$${total.toStringAsFixed(2)}",
                    style: TextStyle(
                      color: wineRed,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }),
              ],
            ),
            const SizedBox(height: 15),

            // Checkout Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  for (var product in favCtrl.favItems) {
                    cartCtrl.addToCart(
                      CartItem(
                        productId: product.id,
                        name: product.name,
                        price: product.price,
                        image: product.image,
                        discountPrice: product.discountPrice,
                        status: product.status,
                      ),
                    );
                  }

                  // Show success message
                  Get.snackbar(
                    "Success",
                    "${favCtrl.favItems.length} items added to cart",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.green,
                    colorText: Colors.white,
                    duration: const Duration(seconds: 2),
                  );

                  // Navigate to cart page (index 3)
                  Get.find<MainNavigationController>().selectedIndex.value = 3;
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: wineRed,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 5,
                  shadowColor: wineRed.withOpacity(0.4),
                ),
                child: const Text(
                  "ADD ALL TO CART",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.1,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
