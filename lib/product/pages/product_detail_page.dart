import 'package:flutter/material.dart';
import 'package:product_api/product/widgets/custom_image.dart';
import '../../data/models/product_model.dart';
import '../../core/extensions/num_extensions.dart';
import '../../core/constants/app_paddings.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class ProductDetailPage extends StatefulWidget {
  final ProductModel product;
  const ProductDetailPage({super.key, required this.product});
  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Məhsul Detalı')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 300,
              child: PageView.builder(
                itemCount: widget.product.images.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return CustomImage(url: widget.product.images.first);
                },
              ),
            ),

            10.h,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.product.images.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4.0),
                  width: _currentIndex == index ? 12.0 : 8.0,
                  height: 8.0,
                  decoration: BoxDecoration(
                    borderRadius: 10.br,
                    color: _currentIndex == index
                        ? AppColors.primary
                        : Colors.grey.shade400,
                  ),
                ),
              ),
            ),

            20.h,
            Padding(
              padding: AppPaddings.screenHorizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.category.name.toString().toUpperCase(),
                    style: AppTextStyles.categoryLabel,
                  ),
                  10.h,
                  Text(widget.product.title, style: AppTextStyles.detailTitle),
                  15.h,
                  const Text(
                    "Məhsul Haqqında",
                    style: AppTextStyles.sectionTitle,
                  ),
                  8.h,
                  Text(
                    widget.product.description,
                    style: AppTextStyles.bodyText,
                  ),
                  30.h,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
