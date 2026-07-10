import 'package:flutter/material.dart';
import 'package:product_api/product/widgets/custom_image.dart';
import '../../../core/constants/app_paddings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/extensions/num_extensions.dart';
import '../../../core/router/pager.dart';
import '../../../core/router/go.dart'; 
import '../../../data/models/product_model.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Go.to(context, Pager.productDetail(product)),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: 10.br),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: CustomImage(url: product.images.first)),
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
  }
}
