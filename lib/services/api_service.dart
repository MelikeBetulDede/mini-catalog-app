import 'dart:convert';

import 'package:flutter_application_1/models/product_model.dart';
import 'package:http/http.dart';

class ApiService {
  Future<ProductModel> fetchProducts() async {
    final response = await get(
      Uri.parse(
        "https://wantapi.com/products.php"
        ),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return ProductModel.fromJson(data);
      } else {
        throw Exception("Failed to load products");
      }
  }
}