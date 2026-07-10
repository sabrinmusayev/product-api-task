import 'package:product_api/data/models/category_model.dart';
import '../../../data/models/product_model.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductSuccess extends ProductState {
  ProductSuccess({required this.products, required this.categories});

  final List<ProductModel> products;
  final List<CategoryModel> categories;
}

class ProductError extends ProductState {
  final String message;
  ProductError(this.message);
}
