import 'package:flutter/material.dart';
import 'package:product_api/core/extensions/num_extensions.dart';
import 'package:product_api/router/go.dart';
import 'package:product_api/services/product_services.dart';
import 'package:product_api/widgets/custom_image.dart';
import '../models/product_model.dart';
import '../core/constants/app_paddings.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_text_styles.dart';
import 'product_detail_page.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  late Future<List<ProductModel>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = ProductService.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite Products'), centerTitle: true),
      body: FutureBuilder<List<ProductModel>>(
        future: _productsFuture,
        builder: (context, asyncSnapshot) {
          if (!asyncSnapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.loading),
            );
          }

          final products = asyncSnapshot.data ?? [];
          return GridView.builder(
            padding: AppPaddings.screenAll,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.8,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];

              return GestureDetector(
                onTap: () {
                  Go.to(context, ProductDetailPage(product: product));
                },
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: 10.br),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(10),
                          ),
                          child: CustomImage(url: product.images.first),
                        ),
                      ),
                      Padding(
                        padding: AppPaddings.smallAll,
                        child: Text(
                          product.title,
                          style: AppTextStyles.cardTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
