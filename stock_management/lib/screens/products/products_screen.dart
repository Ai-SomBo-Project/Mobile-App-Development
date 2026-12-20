import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/product_model.dart';
import '../../providers/product_provider.dart';
import '../../utils/app_theme.dart';
import '../../utils/delete_message.dart';
import '../../utils/message.dart';
import '../../widgets/inventory_search_field.dart';
import '../../widgets/rounded_screen.dart';
import 'product_form_screen.dart';

class ProductsScreen extends ConsumerStatefulWidget {
  const ProductsScreen({super.key});

  @override
  ConsumerState<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends ConsumerState<ProductsScreen> {
  bool _deleting = false;
  String _query = '';

  Future<void> _openProductForm([ProductModel? product]) async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (context) => ProductFormScreen(product: product),
      ),
    );
    if (!mounted || saved != true) return;
    showSnackBar(
        context, product == null ? 'Product added' : 'Product updated');
  }

  Future<void> _deleteProduct(ProductModel product) async {
    if (_deleting) return;
    final confirmed = await showDeleteConfirmation(
      context,
      title: 'Delete Product',
      message: 'Delete "${product.name}" and its stock movement history?',
    );
    // Cancel and dismiss both leave the product untouched.
    if (!mounted || confirmed != true || _deleting) return;

    setState(() => _deleting = true);
    try {
      await ref.read(productsProvider.notifier).deleteProduct(product.id);
      if (mounted) showSnackBar(context, 'Product deleted');
    } catch (_) {
      if (mounted) showSnackBar(context, 'Could not delete product');
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildScaffold(),
        if (_deleting)
          const Positioned.fill(
            child: ModalBarrier(dismissible: false, color: Colors.black45),
          ),
        if (_deleting) const Center(child: CircularProgressIndicator()),
      ],
    );
  }

  Widget _buildScaffold() {
    final products = ref.watch(productsProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(title: const Text('Products')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openProductForm(),
        tooltip: 'Add Product',
        child: const Icon(Icons.add),
      ),
      body: RoundedScreenBody(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: InventorySearchField(
                hintText: 'Search product',
                onChanged: (value) => setState(() => _query = value),
              ),
            ),
            Expanded(
              child: products.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stackTrace) =>
                    const Center(child: Text('Could not load products')),
                data: _buildProductList,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductList(List<ProductModel> items) {
    if (items.isEmpty) {
      return const Center(child: Text('No products yet'));
    }

    // Filter the products already loaded from Laravel.
    final query = _query.trim().toLowerCase();
    final matches = items
        .where((product) => product.name.toLowerCase().contains(query))
        .toList();
    if (matches.isEmpty) {
      return const Center(child: Text('No matching products'));
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
      itemCount: matches.length,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) => _buildProductCard(matches[index]),
    );
  }

  Widget _buildProductCard(ProductModel product) {
    return Card(
      color: AppColors.cardBg,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 6, 8),
        child: Row(
          children: [
            _buildProductImage(product.imageUrl),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(product.category?.name ?? 'Uncategorized',
                      style: const TextStyle(color: AppColors.textGrey)),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 12,
                    runSpacing: 4,
                    children: [
                      Text('Quantity: ${product.stock}'),
                      Text(
                        'USD ${product.price.toStringAsFixed(2)}',
                        style: const TextStyle(color: AppColors.success),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Keep Edit above Delete, beside the selected product.
            Column(
              children: [
                IconButton(
                  tooltip: 'Edit ${product.name}',
                  onPressed: () => _openProductForm(product),
                  icon: const Icon(Icons.edit_outlined),
                  color: AppColors.action,
                ),
                IconButton(
                  tooltip: 'Delete ${product.name}',
                  onPressed: () => _deleteProduct(product),
                  icon: const Icon(Icons.delete_outline),
                  color: AppColors.error,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductImage(String? imageUrl) {
    final url = imageUrl?.trim();
    const placeholder = ColoredBox(
      color: AppColors.background,
      child: Center(child: Icon(Icons.image_outlined)),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox.square(
        dimension: 55,
        // Keep a placeholder when the product has no image.
        child: url == null || url.isEmpty
            ? placeholder
            : Image.network(
                url,
                fit: BoxFit.cover,
                // Keep the card layout stable if the image fails to load.
                errorBuilder: (context, error, stackTrace) => placeholder,
              ),
      ),
    );
  }
}
