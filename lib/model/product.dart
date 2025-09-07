import 'dart:convert';

import 'package:flutter/services.dart';

class Product {
  final int id;
  final String name;
  final double price;
  final String image;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      price: json['price'],
      image: json['image'],
    );
  }
}

class Category {
  final String name;
  final List<Product> products;

  Category({
    required this.name,
    required this.products,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    var productsJson = json['products'] as List;
    List<Product> productsList =
    productsJson.map((p) => Product.fromJson(p)).toList();

    return Category(
      name: json['name'],
      products: productsList,
    );
  }
}

Future<List<Category>> loadCategories() async {
  final String response = await rootBundle.loadString('assets/dummy_data.json');
  final data = json.decode(response);
  var categoriesJson = data['categories'] as List;
  return categoriesJson.map((c) => Category.fromJson(c)).toList();
}
