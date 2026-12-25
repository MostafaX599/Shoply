import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../theme/app_colors.dart';
import '../widgets/circle_icon_button.dart';
import '../widgets/info_row.dart';
import '../widgets/product_image.dart';
import '../widgets/rating_star.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final ProductModel product;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final inStock = product.stock > 0;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(20)),
                  child: SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.48,
                    width: double.infinity,
                    child: ProductImage(
                      url: product.image,
                      colors: const [Color(0xFF6A5BC4), Color(0xFF1F1B45)],
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleIconButton(
                          icon: Icons.arrow_back,
                          tooltip: 'Back',
                          onPressed: () => Navigator.pop(context),
                        ),
                        CircleIconButton(
                          icon: _isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          tooltip: 'Favorite',
                          onPressed: () =>
                              setState(() => _isFavorite = !_isFavorite),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      style: const TextStyle(
                          fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        RatingStar(rating: product.rating, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          '(${product.reviewCount} reviews)',
                          style: const TextStyle(
                              color: AppColors.muted, fontSize: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '\$${product.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: AppColors.accent,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(height: 36),
                    InfoRow(
                      icon: Icons.sell,
                      label: 'Brand:',
                      value: product.brand,
                    ),
                    InfoRow(
                      icon: Icons.inventory_2,
                      label: 'Stock:',
                      value: inStock
                          ? 'In Stock (${product.stock})'
                          : 'Out of Stock',
                      valueColor:
                          inStock ? AppColors.inStock : Colors.redAccent,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Description',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product.description,
                      style: const TextStyle(
                          color: AppColors.muted, fontSize: 16, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
