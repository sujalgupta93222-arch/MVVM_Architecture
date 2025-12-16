import 'dart:convert';
import 'package:flutter/services.dart';
import '../model/product_model.dart';

class ProductRepository {

  Future<List<Product>> getProducts() async {
    final String response =
        await rootBundle.loadString('assets/images/product.json');

    final List data = json.decode(response);

    return data.map((e) => Product.fromJson(e)).toList();
  }
}
