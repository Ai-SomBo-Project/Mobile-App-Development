import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../providers/categories_provider.dart';
import '../../providers/inventory_overview_provider.dart';
import '../../providers/product_provider.dart';
import '../../providers/transaction_provider.dart';
import '../../utils/app_theme.dart';
import '../../widgets/rounded_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({
    super.key,
    required this.openProducts,
    required this.openMovements,
  });

  final VoidCallback openProducts;
  final VoidCallback openMovements;

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(productsProvider);
    ref.invalidate(categoriesProvider);
    ref.invalidate(transactionsProvider);
    try {
      await ref.read(inventoryOverviewProvider.future);
    } catch (_) {
      // The overview displays a retry button when loading fails.
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overview = ref.watch(inventoryOverviewProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        centerTitle: false,
        title: const Text('Stock Management'),
        actions: [
          IconButton(
            tooltip: 'Refresh dashboard',
            icon: const Icon(Icons.refresh),
            onPressed: () => _refresh(ref),
          ),
        ],
      ),
      body: RoundedScreenBody(
        child: overview.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Center(
            child: TextButton(
              onPressed: () => _refresh(ref),
              child: const Text('Could not load inventory · Retry'),
            ),
          ),
          data: (data) => RefreshIndicator(
            onRefresh: () => _refresh(ref),
            child: _buildOverview(data),
          ),
        ),
      ),
    );
  }

  Widget _buildOverview(InventoryOverview data) {
    final money = NumberFormat.simpleCurrency(name: 'USD');
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: _tile('Products', Icons.inventory_2_outlined,
                  value: '${data.products.length}',
                  background: Colors.blue.shade800),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _tile('In Stock', Icons.warehouse_outlined,
                  value: '${data.units} units', background: AppColors.success),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          margin: EdgeInsets.zero,
          color: const Color(0xFF9C310B),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Total Inventory Value',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Text(money.format(data.value),
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                const Divider(color: Colors.white38),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _valueDetail('Average per unit',
                          money.format(data.averageUnitValue)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _valueDetail('Most valuable product',
                          data.mostValuableProduct?.name ?? '—'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Text('Quick Access', style: _heading),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
                child:
                    _tile('Products', Icons.inventory_2, onTap: openProducts)),
            const SizedBox(width: 10),
            Expanded(
                child:
                    _tile('Movements', Icons.swap_horiz, onTap: openMovements)),
          ],
        ),
        const SizedBox(height: 24),
        const Text('Summary', style: _heading),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _tile('Categories', Icons.category_outlined,
                  value: '${data.categories.length}'),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _tile('Movements', Icons.swap_horiz,
                  value: '${data.movements.length}'),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _buildRecentTransactions(data),
      ],
    );
  }

  static const _heading = TextStyle(fontSize: 18, fontWeight: FontWeight.bold);

  Widget _buildRecentTransactions(InventoryOverview data) {
    final productsById = {
      for (final product in data.products) product.id: product
    };
    return Card(
      margin: EdgeInsets.zero,
      color: AppColors.cardBg,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Recent Transactions', style: _heading),
            if (data.movements.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text('No transactions yet'),
              ),
            for (final movement in data.movements.take(5))
              Builder(builder: (context) {
                final product = productsById[movement.productId];
                final incoming = movement.type == 'IN';
                final color = incoming ? AppColors.success : AppColors.error;
                final icon = Icon(
                  incoming ? Icons.arrow_downward : Icons.arrow_upward,
                  color: color,
                );
                final url = product?.imageUrl?.trim();
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: ColoredBox(
                      color: AppColors.background,
                      child: SizedBox.square(
                        dimension: 40,
                        child: url == null || url.isEmpty
                            ? icon
                            : Image.network(url,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    icon),
                      ),
                    ),
                  ),
                  title: Text(product?.name ??
                      movement.productName ??
                      'Product #${movement.productId}'),
                  subtitle: Text(incoming ? 'Stock IN' : 'Stock OUT'),
                  trailing: Text(
                    '${incoming ? '+' : '−'}${movement.qty}',
                    style: TextStyle(color: color, fontWeight: FontWeight.bold),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }

  Widget _valueDetail(String label, String value) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70)),
          Text(value,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      );

  Widget _tile(String label, IconData icon,
      {String? value, Color? background, VoidCallback? onTap}) {
    final foreground = background == null ? AppColors.textDark : Colors.white;
    return Card(
      margin: EdgeInsets.zero,
      color: background ?? AppColors.cardBg,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(icon,
                  color: background == null ? AppColors.primary : foreground),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: TextStyle(color: foreground)),
                    if (value != null)
                      Text(value,
                          style: TextStyle(
                              color: foreground,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
