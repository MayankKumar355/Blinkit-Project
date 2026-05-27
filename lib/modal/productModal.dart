import 'package:flutter/cupertino.dart';

class Product {
  final String id;
  final String name;
  final String image;
  final int price;
  final int mrp;
  final String weight;
  final int deliveryTimeMins;
  final bool inStock;
  final bool isBestseller;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.mrp,
    required this.weight,
    required this.deliveryTimeMins,
    required this.inStock,
    this.isBestseller = false,
  });

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': name,
      'image': image,
      'price': price,
      'mrp': mrp,
      'weight': weight,
      'deliveryTimeMins': deliveryTimeMins,
      'stock': inStock,
      'isBestseller': isBestseller,
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    print("Backend Image URL: ${json['image']}");

    return Product(
      id: json['_id']?.toString() ?? '',
      name: json['title']?.toString() ?? 'No Name',

      image: json['image']?.toString() ?? 'https://via.placeholder.com/150',

      price: (json['price'] ?? 0).toInt(),
      mrp: (json['mrp'] ?? json['price'] ?? 0).toInt(),
      weight: json['weight']?.toString() ?? 'Pack',
      deliveryTimeMins: (json['deliveryTimeMins'] ?? 0).toInt(),
      inStock: json['stock'] == null ? true : (json['stock'] == true),
      isBestseller: json['isBestseller'] == true,
    );
  }
}