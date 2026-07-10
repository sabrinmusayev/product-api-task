import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_api/product/cubit/product_cubit.dart';
import 'package:product_api/product/pages/product_detail_page.dart';
import 'package:product_api/product/pages/products_page.dart';
import '../../data/models/product_model.dart';
import '../../data/repositories/product_repository.dart';

class Pager {
  Pager._();
  static Widget get products => BlocProvider(
    create: (context) => ProductCubit(ProductRepository())..fetchHomeData(),
    child: const ProductsPage(),
  );

  static Widget productDetail(ProductModel product) =>
      ProductDetailPage(product: product);
}
