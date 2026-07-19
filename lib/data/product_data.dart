import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/product.dart';

// Gerçek bir API yok, ürünler projeye gömülü JSON dosyasından okunuyor.
Future<List<Product>> loadProducts() async {
  final jsonString = await rootBundle.loadString('assets/data/products.json');
  final List<dynamic> jsonList = jsonDecode(jsonString) as List<dynamic>;

  return jsonList
      .map((item) => Product.fromJson(item as Map<String, dynamic>))
      .toList();
}
