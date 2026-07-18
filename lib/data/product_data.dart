import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/product.dart';

// assets/data/products.json dosyasını okuyup Product listesine çevirir.
// Gerçek bir API yerine, projeye gömülü (local) bir JSON dosyası kullanılır.
Future<List<Product>> loadProducts() async {
  final jsonString = await rootBundle.loadString('assets/data/products.json');
  final List<dynamic> jsonList = jsonDecode(jsonString) as List<dynamic>;

  return jsonList
      .map((item) => Product.fromJson(item as Map<String, dynamic>))
      .toList();
}
