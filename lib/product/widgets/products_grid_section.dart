import 'package:flutter/material.dart';
import '../../../core/constants/app_paddings.dart';
import '../../../data/models/product_model.dart';
import 'product_card.dart';

class ProductsGridSection extends StatelessWidget {
  
  final List<ProductModel> products;
  const ProductsGridSection({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: AppPaddings.screenHorizontal,
            child: Text(
              'Bütün Məhsullar',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: AppPaddings.screenAll,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.8,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) =>
                  ProductCard(product: products[index]),
            ),
          ),
        ],
      ),
    );
  }
}
