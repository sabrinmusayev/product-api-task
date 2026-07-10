import 'package:product_api/data/models/category_model.dart';
import '../models/product_model.dart';

abstract class ProductContract {
  Future<List<ProductModel>> fetchProducts();
  Future<List<CategoryModel>> fetchCategories();
}
