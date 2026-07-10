import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_api/data/contracts/product_contract.dart';
import 'package:product_api/data/models/category_model.dart';
import 'package:product_api/data/models/product_model.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
final ProductContract _repository;

  ProductCubit(this._repository) : super(ProductInitial());

  Future<void> fetchHomeData() async {
    try {
      emit(ProductLoading());

      final results = await Future.wait([
        _repository.fetchProducts(),
        _repository.fetchCategories(),
      ]);

      final fetchedProducts = results[0] as List<ProductModel>;
      final fetchedCategories = results[1] as List<CategoryModel>;

      emit(
        ProductSuccess(
          products: fetchedProducts,
          categories: fetchedCategories,
        ),
      );
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
