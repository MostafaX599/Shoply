import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ApiService {
  // limit=0 returns every product in a single request.
  static final Uri _productsUrl =
      Uri.parse('https://dummyjson.com/products?limit=0');

  Future<List<ProductModel>> fetchProducts() async {
    final response =
        await http.get(_productsUrl).timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('Request failed: ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return (data['products'] as List<dynamic>)
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
