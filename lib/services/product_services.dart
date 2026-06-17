import 'package:http/http.dart' as http;
import '../models/product_model.dart';
import '../core/constants/api_constants.dart'; 

class ProductService {
  static Future<List<ProductModel>> getProducts() async {
    final url = Uri.parse(ApiConstants.baseUrl);
    final response = await http.get(url);

    if (response.statusCode >= 200 && response.statusCode <= 299) {
      return productModelFromJson(response.body);
    } else {
      throw Exception(response.statusCode.toString());
    }
  }
}
