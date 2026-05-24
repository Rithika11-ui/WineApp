import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  String productId;
  String name;
  double price;
  int quantity;
  String description;
  String status;
  double rating;
  String image;
  String categoryid;
  double dicountPrice;
  DateTime createdAt;

  Product({
    required this.productId,
    required this.name,
    required this.price,
    this.quantity = 1,
    required this.description,
    required this.status,
    required this.rating,
    required this.image,
    required this.categoryid,
    required this.dicountPrice,
    required this.createdAt,
  });

  factory Product.fromJson(Map<String, dynamic> json, String id) {
    return Product(
      productId: id,
      name: json['name'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      quantity: json['quantity'] is int
          ? json['quantity']
          : int.tryParse(json['quantity']?.toString() ?? '1') ?? 1,
      description: json['description'] ?? '',
      status: json['status'] ?? 'Available',
      rating: (json['rating'] ?? 5.0).toDouble(),
      image: json['image'] ?? '',
      categoryid: json['categoryid'] ?? '',
      dicountPrice: (json['discountPrice'] ?? 0).toDouble(),
      createdAt: json['createdAt'] != null
          ? (json['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }
}
