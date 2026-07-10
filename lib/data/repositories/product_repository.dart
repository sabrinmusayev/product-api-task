import 'package:product_api/data/contracts/product_contract.dart';
import 'package:product_api/data/models/category_model.dart';
import 'package:product_api/data/services/product_services.dart';
import '../models/product_model.dart';

class ProductRepository implements ProductContract {
  final ProductService _productService = ProductService();

  @override
  Future<List<ProductModel>> fetchProducts() async =>
      await _productService.getProducts();

  @override
  Future<List<CategoryModel>> fetchCategories() async =>
      await _productService.getCategories();
}
