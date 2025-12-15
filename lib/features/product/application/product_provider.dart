import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../domain/product.dart';
import '../data/product_local_storage.dart';

class ProductProvider extends ChangeNotifier {
  final ProductLocalStorage _storage = ProductLocalStorage();
  final Uuid _uuid = const Uuid();

  final List<Product> _products = [];

  /// Expose state sebagai read-only
  List<Product> get products => List.unmodifiable(_products);

  /// LOAD
  Future<void> loadProducts() async {
    try {
      final data = await _storage.loadProducts();
      _products
        ..clear()
        ..addAll(data);
      notifyListeners();
    } catch (e) {
      // error handling
    }
  }

  /// CREATE
  Future<void> addProduct({
    required String name,
    required int stock,
    required double price,
  }) async {
    final product = Product(
      id: _uuid.v4(),
      name: name,
      stock: stock,
      price: price,
    );

    _products.add(product);
    await _storage.saveProducts(_products);
    notifyListeners();
  }

  /// UPDATE
  Future<void> updateProduct(Product updated) async {
    final index = _products.indexWhere((e) => e.id == updated.id);
    if (index == -1) return;

    _products[index] = updated;
    await _storage.saveProducts(_products);
    notifyListeners();
  }

  /// DELETE
  Future<void> deleteProduct(String id) async {
    _products.removeWhere((e) => e.id == id);
    await _storage.saveProducts(_products);
    notifyListeners();
  }

  /// BUSINESS RULE
  /// Cek apakah nama produk sudah ada (case-insensitive)
  bool isNameExists(String name, {String? ignoreId}) {
    final normalized = name.trim().toLowerCase();

    return _products.any(
      (product) =>
          product.name.trim().toLowerCase() == normalized &&
          product.id != ignoreId,
    );
  }
}
