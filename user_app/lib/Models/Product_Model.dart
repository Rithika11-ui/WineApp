import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String name;
  final String image;
  final double price;
  final String description;
  final double rating;
  final int quantity;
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
      discountPrice: (data['discountPrice'] ?? 0).toDouble(),
      categoryId: int.tryParse(data['categoryid'].toString()) ?? 1,
    );
  }
}
