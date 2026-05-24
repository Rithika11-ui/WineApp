import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:user_app/Controller/Cart_Controller.dart';
import 'package:user_app/Controller/Favorite_Controller.dart';
import 'package:user_app/Controller/Product_Controller.dart';
import 'package:user_app/screens/ProductDetails.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  final Color wineRed = const Color(0xFF640D14);
  final Color charcoal = const Color(0xFF2D2D2D);
  final Color creamBg = const Color(0xFFfffaed);

  final FavoriteController favController = Get.find<FavoriteController>();
  final CartController cartController = Get.find<CartController>();
  final ProductController productController = Get.put(ProductController());

  final TextEditingController searchController = TextEditingController();

  // ✅ FIX 1: Explicitly define as Rx types so Obx can read them
  final RxInt selectedCategoryId = 0.obs;
  final RxString searchQuery = ''.obs;

  final RxList<Map<String, dynamic>> categories = <Map<String, dynamic>>[
    {'name': 'All', 'id': 0},
  ].obs;

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> loadCategories() async {
    try {
      final categoriesSnapshot = await FirebaseFirestore.instance
          .collection('Category')
          .get();

      List<Map<String, dynamic>> fetchedCategories = [
        {'name': 'All', 'id': 0},
      ];

      for (var doc in categoriesSnapshot.docs) {
        int categoryId = int.tryParse(doc.id) ?? 0;
        String categoryName = doc['name'] ?? 'Unknown';
        categoryName = categoryName.replaceAll(' Wine', '');

        if (categoryId > 0) {
          fetchedCategories.add({'name': categoryName, 'id': categoryId});
        }
      }

      fetchedCategories.sort(
        (a, b) => (a['id'] as int).compareTo(b['id'] as int),
      );
      categories.value = fetchedCategories;
    } catch (e) {
      categories.value = [
        {'name': 'All', 'id': 0},
        {'name': 'Red', 'id': 1},
        {'name': 'Rose', 'id': 2},
        {'name': 'White', 'id': 3},
        {'name': 'Sparkling', 'id': 4},
      ];
    }
  }

  List<dynamic> getFilteredProducts() {
    return productController.products.where((product) {
      final String name = product.name?.toString().toLowerCase() ?? '';
      final bool matchesSearch = name.contains(searchQuery.value.toLowerCase());
      final int pCategoryId =
          int.tryParse(product.categoryId?.toString() ?? '0') ?? 0;
      final bool matchesCategory =
          selectedCategoryId.value == 0 ||
          pCategoryId == selectedCategoryId.value;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamBg,
      appBar: AppBar(
        title: Text(
          "ALL VINTAGES",
          style: TextStyle(
            color: charcoal,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      // ✅ FIX 3: Use a Column with Expanded to prevent RenderFlex overflow
      body: Column(
        children: [
          // Redesigned Search Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 15, 20, 10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: wineRed.withOpacity(0.08),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      onChanged: (value) => searchQuery.value = value,
                      style: TextStyle(
                        color: charcoal,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Search your favorite vintage...',
                        hintStyle: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 15,
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Icon(
                            Icons.search_rounded,
                            color: wineRed,
                            size: 26,
                          ),
                        ),
                        suffixIcon: Obx(
                          () => searchQuery.value.isNotEmpty
                              ? IconButton(
                                  icon: Icon(
                                    Icons.close_rounded,
                                    color: charcoal,
                                    size: 16,
                                  ),
                                  onPressed: () {
                                    searchController.clear();
                                    searchQuery.value = '';
                                  },
                                )
                              : const SizedBox.shrink(),
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 15,
                        ),
                      ),
                    ),
                  ),
                  Container(height: 25, width: 1, color: Colors.grey[200]),
                  IconButton(
                    icon: Icon(Icons.tune_rounded, color: wineRed, size: 22),
                    onPressed: () {},
                  ),
                  const SizedBox(width: 5),
                ],
              ),
            ),
          ),

          // Category Selector
          Container(
            height: 60,
            margin: const EdgeInsets.only(bottom: 10),
            child: Obx(
              () => ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return Obx(() {
                    final isSelected =
                        selectedCategoryId.value == category['id'];
                    return GestureDetector(
                      onTap: () =>
                          selectedCategoryId.value = category['id'] as int,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? wineRed : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: isSelected
                                  ? wineRed.withOpacity(0.3)
                                  : Colors.black.withOpacity(0.05),
                              blurRadius: isSelected ? 12 : 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            category['name'] ?? '',
                            style: TextStyle(
                              color: isSelected ? Colors.white : charcoal,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    );
                  });
                },
              ),
            ),
          ),

          // Product Grid
          Expanded(
            child: Obx(() {
              if (productController.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(
                    color: wineRed,
                    strokeWidth: 3,
                  ),
                );
              }

              final filteredProducts = getFilteredProducts();

              if (filteredProducts.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.wine_bar_outlined,
                        size: 80,
                        color: Colors.grey.withOpacity(0.3),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "No wines found",
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                    ],
                  ),
                );
              }

              return GridView.builder(
                padding: const EdgeInsets.all(22),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio:
                      0.45, 
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 20,
                ),
                itemCount: filteredProducts.length,
                itemBuilder: (context, index) =>
                    _buildSingleProductWidget(filteredProducts[index]),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildSingleProductWidget(dynamic product) {
    final String title = product.name?.toString() ?? 'Unknown Wine';
    final double price = (product.price ?? 0.0).toDouble();
    final String img = product.image?.toString() ?? '';
    final String status = product.status?.toString() ?? '';
    final Color statusColor = (product.quantity ?? 0) > 0
        ? Colors.green
        : Colors.red;
    final double discountPrice = (product.discountPrice ?? 0.0).toDouble();
    final double rating = (product.rating ?? 0.0).toDouble();

    return GestureDetector(
      onTap: () => Get.to(() => DetailsPage(product: product)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            Expanded(
              flex: 10,
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Center(
                      child: img.startsWith('assets/')
                          ? Image.asset(img, fit: BoxFit.contain)
                          : Image.network(
                              img,
                              fit: BoxFit.contain,
                              errorBuilder: (c, e, s) => Icon(
                                Icons.wine_bar,
                                color: wineRed,
                                size: 60,
                              ),
                            ),
                    ),
                  ),
                  Positioned(
                    top: 15,
                    right: 15,
                    child: Column(
                      children: [
                        if (status.isNotEmpty)
                          _statusBadge(status, statusColor),
                        const SizedBox(height: 8),
                        Obx(
                          () => GestureDetector(
                            onTap: () => favController.toggleFavorite(product),
                            child: _heartIcon(
                              favController.isFavorite(product.id),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 12,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Vintage Collection",
                      style: TextStyle(color: Colors.grey, fontSize: 10),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          rating.toString(),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Expanded(
                      child: Text(
                        product.description?.toString() ?? '',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 13,
                          height: 1.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (discountPrice > 0)
                              Text(
                                "\$${price.toStringAsFixed(2)}",
                                style: const TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.grey,
                                  fontSize: 13,
                                ),
                              ),
                            Text(
                              "\$${(discountPrice > 0 ? discountPrice : price).toStringAsFixed(2)}",
                              style: TextStyle(
                                color: wineRed,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                        _addButton(() {
                          final cartItem = CartItem(
                            productId: product.id,
                            name: title,
                            price: price,
                            image: img,
                            status: status,
                            discountPrice: discountPrice,
                          );
                          cartController.addToCart(cartItem);
                          Get.snackbar(
                            "Added",
                            "$title added!",
                            backgroundColor: wineRed,
                            colorText: Colors.white,
                          );
                        }),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusBadge(String txt, Color col) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: col,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      txt,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 9,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  Widget _heartIcon(bool isFav) => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white,
      shape: BoxShape.circle,
      boxShadow: [
        BoxShadow(
          color: wineRed.withOpacity(0.15),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Icon(
      isFav ? Icons.favorite : Icons.favorite_border,
      color: wineRed,
      size: 18,
    ),
  );

  Widget _addButton(VoidCallback onTap) => InkWell(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: wineRed,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(Icons.add, color: Colors.white, size: 22),
    ),
  );
}
