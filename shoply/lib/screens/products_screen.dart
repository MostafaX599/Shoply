import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../services/api_service.dart';
import '../theme/app_colors.dart';
import '../widgets/circle_icon_button.dart';
import '../widgets/product_card.dart';
import 'product_details_screen.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final _searchFocus = FocusNode();
  late Future<List<ProductModel>> _products;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _products = ApiService().fetchProducts();
  }

  @override
  void dispose() {
    _searchFocus.dispose();
    super.dispose();
  }

  void _retry() {
    setState(() {
      _products = ApiService().fetchProducts();
    });
  }

  void _openDetails(ProductModel product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsScreen(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.shopping_bag,
                      color: AppColors.accent, size: 44),
                  const SizedBox(width: 12),
                  const Text(
                    'Shoply',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  CircleIconButton(
                    icon: Icons.search,
                    tooltip: 'Search',
                    onPressed: _searchFocus.requestFocus,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                focusNode: _searchFocus,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search for products...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: AppColors.field,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(child: _buildProducts()),
          ],
        ),
      ),
    );
  }

  Widget _buildProducts() {
    return FutureBuilder<List<ProductModel>>(
      future: _products,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Could not load products. Check your connection.'),
                const SizedBox(height: 12),
                FilledButton(
                    onPressed: _retry, child: const Text('Try again')),
              ],
            ),
          );
        }

        // Search filters the loaded list, so no extra request is made.
        final query = _query.trim().toLowerCase();
        final results = snapshot.data!
            .where((p) => p.title.toLowerCase().contains(query))
            .toList();

        if (results.isEmpty) {
          return const Center(child: Text('No products match your search.'));
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 240,
            childAspectRatio: 0.7,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
          ),
          itemCount: results.length,
          itemBuilder: (_, index) => ProductCard(
            product: results[index],
            onTap: () => _openDetails(results[index]),
          ),
        );
      },
    );
  }
}
