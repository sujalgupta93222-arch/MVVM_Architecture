import 'package:flutter/material.dart';
import 'package:mvvm/respository/product_repository.dart';
import '../model/product_model.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductRepository _repo = ProductRepository();

  List<Product> products = [];
  bool isLoading = false;

  Future<void> fetchProducts() async {
    isLoading = true;
    notifyListeners();

    products = await _repo.getProducts();

    isLoading = false;
    notifyListeners();
  }
}
