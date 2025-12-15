import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/product.dart';

class ProductLocalStorage {
  static const _storageKey = 'products';

  Future<List<Product>> loadProducts() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_storageKey);

    if (jsonString == null) return [];

    final List decoded = jsonDecode(jsonString);
    return decoded.map((e) => Product.fromJson(e)).toList();
  }

  Future<void> saveProducts(List<Product> products) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(products.map((e) => e.toJson()).toList());

    await prefs.setString(_storageKey, jsonString);
  }
}
