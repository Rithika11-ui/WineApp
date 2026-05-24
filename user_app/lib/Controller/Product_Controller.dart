import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class Product {
  final String id;
  final String name;
  final String image;
  final double price;
  final String description;
  final double rating;
  final int quantity;
  final String status;
  final double discountPrice;
  final int categoryId;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.description,
    required this.rating,
    required this.quantity,
    required this.status,
    required this.discountPrice,
    required this.categoryId,
  });

  factory Product.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Product(
      id: doc.id,
      name: data['name'] ?? '',
      image: data['image'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      description: data['description'] ?? '',
      rating: (data['rating'] ?? 0).toDouble(),
      quantity: data['quantity'] ?? 0,
      status: data['status'] ?? '',
      discountPrice: (data['discountPrice'] ?? 0).toDouble(),
      categoryId: int.tryParse(data['categoryid'].toString()) ?? 1,
    );
  }
}

class ProductController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  var products = <Product>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  void fetchProducts() {
    isLoading.value = true;

    _db
        .collection('products')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen((snapshot) {
          products.value = snapshot.docs
              .map((doc) => Product.fromFirestore(doc))
              .toList();
          isLoading.value = false;
        });
  }
}
