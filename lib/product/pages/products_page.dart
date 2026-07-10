import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../cubit/product_cubit.dart';
import '../cubit/product_state.dart';
import '../widgets/categories_section.dart';
import '../widgets/products_grid_section.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ana Səhifə'), centerTitle: true),

      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<ProductCubit>().fetchHomeData(),
        child: const Icon(Icons.refresh),
      ),

      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading || state is ProductInitial) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          else if (state is ProductError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          else if (state is ProductSuccess) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CategoriesSection(categories: state.categories),

                const Divider(),

                ProductsGridSection(products: state.products),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
