import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_app/Controller/Favorite_Controller.dart';
import 'package:user_app/Controller/Cart_Controller.dart';
import 'package:user_app/screens/Cart.dart';

class DetailsPage extends StatefulWidget {
  final dynamic product;

  const DetailsPage({super.key, required this.product});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  // Controllers
  final FavoriteController favController = Get.find<FavoriteController>();
  final CartController cartController = Get.find<CartController>();

  // Style Colors
  final Color wineRed = const Color(0xFF640D14);
  final Color charcoal = const Color(0xFF2D2D2D);
  final Color creamBg = const Color(0xFFfffaed);

  @override
  Widget build(BuildContext context) {
    // Safe parsing to prevent Null subtype errors
    final double displayPrice = (widget.product.price ?? 0.0).toDouble();
    final double displayRating = (widget.product.rating ?? 0.0).toDouble();
    final double discount = (widget.product.discountPrice ?? 0.0).toDouble();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: MediaQuery.of(context).size.height * 0.45,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: creamBg,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                    bottomRight: Radius.circular(50),
                  ),
                ),
                child: Hero(
                  tag: widget.product.name,
                  child: Padding(
                    padding: const EdgeInsets.all(40.0),
                    child: widget.product.image.toString().startsWith('assets/')
                        ? Image.asset(widget.product.image, fit: BoxFit.contain)
                        : Image.network(
                            widget.product.image,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) =>
                                Icon(Icons.wine_bar, size: 100, color: wineRed),
                          ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildCircleBtn(
                      Icons.arrow_back_ios_new,
                      () => Navigator.pop(context),
                    ),
                    Obx(() {
                      bool isFav = favController.isFavorite(widget.product.id);
                      return _buildCircleBtn(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        () {
                          favController.toggleFavorite(widget.product);
                        },
                        color: isFav ? wineRed : charcoal,
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.product.name ?? "Unknown Vintage",
                          style: TextStyle(
                            color: charcoal,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      _buildRatingBadge(displayRating.toString()),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Vintage Collection",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 25),
                  const Text(
                    "Description",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.product.description ??
                        "No description available for this vintage.",
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.fromLTRB(25, 20, 25, 40),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, -5),
                ),
              ],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Row(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Price",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    Text(
                      "\$${displayPrice.toStringAsFixed(2)}",
                      style: TextStyle(
                        color: wineRed,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 30),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      final itemToAdd = CartItem(
                        productId: widget.product.id,
                        name: widget.product.name,
                        price: displayPrice,
                        image: widget.product.image,
                        discountPrice: discount,
                        status: (widget.product.quantity ?? 0) > 0
                            ? "In Stock"
                            : "Out of Stock",
                      );

                      cartController.addToCart(itemToAdd);

                      Get.to(() => const CartPage());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: wineRed,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "Go to Checkout",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleBtn(IconData icon, VoidCallback onTap, {Color? color}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: Icon(icon, size: 20, color: color ?? charcoal),
      ),
    );
  }

  Widget _buildRatingBadge(String rating) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, color: Colors.amber, size: 18),
          const SizedBox(width: 6),
          Text(
            rating,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ],
      ),
    );
  }
}
