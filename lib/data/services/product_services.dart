import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:product_api/data/models/category_model.dart';
import '../models/product_model.dart';
import '../../core/constants/api_constants.dart';

class ProductService {
  Future<List<ProductModel>> getProducts() async {
    final url = Uri.parse(ApiConstants.baseUrl);
    final response = await http.get(url);

    if (response.statusCode >= 200 && response.statusCode <= 299) {
      return productModelFromJson(response.body);
    } else {
      throw Exception(response.statusCode.toString());
    }
  }

  Future<List<CategoryModel>> getCategories() async {
    final url = Uri.parse(ApiConstants.categoryUrl);
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => CategoryModel.fromJson(e)).toList();
    }
    throw Exception(response.statusCode.toString());
  }
}
