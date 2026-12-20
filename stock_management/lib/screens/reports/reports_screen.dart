import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../../providers/categories_provider.dart';
import '../../providers/inventory_overview_provider.dart';
import '../../providers/product_provider.dart';
import '../../providers/transaction_provider.dart';
import '../../utils/app_theme.dart';
import '../../utils/message.dart';
import '../../widgets/rounded_screen.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key, this.exportOnly = false});

  final bool exportOnly;

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  final _money = NumberFormat.simpleCurrency(name: 'USD');
  bool _showAllCategories = false;
  bool _exporting = false;

  @override
  Widget build(BuildContext context) {
    final overview = ref.watch(inventoryOverviewProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        title: Text(widget.exportOnly ? 'Export Data to CSV' : 'Reports'),
      ),
      body: RoundedScreenBody(
        child: overview.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Center(
            child: TextButton(
              onPressed: () {
                ref.invalidate(productsProvider);
                ref.invalidate(categoriesProvider);
                ref.invalidate(transactionsProvider);
              },
              child: const Text('Could not load reports · Retry'),
            ),
          ),
          data: _buildReport,
        ),
      ),
    );
  }

  Widget _buildReport(InventoryOverview data) {
    final categories = data.categorySummaries;
    final visible = _showAllCategories ? categories : categories.take(3);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (!widget.exportOnly) ...[
          Row(
            children: [
              Expanded(
                child: _panel([
                  _stat(Icons.inventory_2_outlined, 'Products',
                      '${data.products.length}', Colors.blue.shade800),
                ]),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _panel([
                  _stat(Icons.payments_outlined, 'Total Value',
                      _money.format(data.value), AppColors.success),
                ]),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _panel([
            Row(
              children: [
                const Expanded(child: Text('Top Categories', style: _heading)),
                if (categories.length > 3)
                  TextButton(
                    onPressed: () => setState(
                        () => _showAllCategories = !_showAllCategories),
                    child: Text(_showAllCategories ? 'Show less' : 'View all'),
                  ),
              ],
            ),
            if (categories.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text('No products to group yet'),
              ),
            for (final category in visible)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(category.name),
                subtitle: Text(
                    '${category.products} products · ${category.units} units'),
                trailing: Text(_money.format(category.value),
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
          ]),
          const SizedBox(height: 12),
          _panel([
            const Text('Recent Movements', style: _heading),
            if (data.movements.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text('No movements yet'),
              ),
            for (final movement in data.movements.take(5))
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  movement.type == 'IN'
                      ? Icons.arrow_downward
                      : Icons.arrow_upward,
                  color: movement.type == 'IN'
                      ? AppColors.success
                      : AppColors.error,
                ),
                title: Text(
                    movement.productName ?? 'Product #${movement.productId}'),
                subtitle: Text(_dateLabel(movement.createdAt)),
                trailing:
                    Text('${movement.type == 'IN' ? '+' : '−'}${movement.qty}'),
              ),
          ]),
          const SizedBox(height: 12),
        ],
        _panel([
          const Text('Export Reports', style: _heading),
          ListTile(
            leading: const Icon(Icons.description_outlined),
            title: const Text('Current Stock'),
            subtitle:
                const Text('Export products in stock and their values as CSV.'),
            trailing: const Icon(Icons.chevron_right),
            enabled: !_exporting,
            onTap: () => _export('current-stock', [
              ['Product', 'Units', 'Unit price (USD)', 'Stock value (USD)'],
              for (final product
                  in data.products.where((item) => item.stock > 0))
                [
                  product.name,
                  product.stock,
                  product.price,
                  product.stock * product.price,
                ],
            ]),
          ),
          ListTile(
            leading: const Icon(Icons.category_outlined),
            title: const Text('Inventory by Category'),
            subtitle: const Text('Export category totals as CSV.'),
            trailing: const Icon(Icons.chevron_right),
            enabled: !_exporting,
            onTap: () => _export('inventory-by-category', [
              ['Category', 'Products', 'Units', 'Stock value (USD)'],
              for (final category in categories)
                [
                  category.name,
                  category.products,
                  category.units,
                  category.value
                ],
            ]),
          ),
        ]),
      ],
    );
  }

  String _dateLabel(String raw) {
    final date = DateTime.tryParse(raw)?.toLocal();
    return date == null ? raw : DateFormat.yMMMd().add_jm().format(date);
  }

  static const _heading = TextStyle(fontWeight: FontWeight.bold, fontSize: 17);

  Widget _panel(List<Widget> children) => Card(
        margin: EdgeInsets.zero,
        color: AppColors.cardBg,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          ),
        ),
      );

  Widget _stat(IconData icon, String label, String value, Color color) => Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: _heading),
                Text(label, style: const TextStyle(color: AppColors.textGrey)),
              ],
            ),
          ),
        ],
      );

  String _csvCell(Object value) {
    if (value is double) return value.toStringAsFixed(2);
    if (value is int) return value.toString();
    final text = value.toString();
    // Keep inventory names that start with formula characters as plain text.
    final safe =
        RegExp(r'^\s*[=+@-]|^[\t\r\n]').hasMatch(text) ? "'$text" : text;
    return '"${safe.replaceAll('"', '""')}"';
  }

  Future<void> _export(String name, List<List<Object>> rows) async {
    if (_exporting) return;
    setState(() => _exporting = true);
    final csv = rows.map((row) => row.map(_csvCell).join(',')).join('\r\n');
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File(path.join(
        directory.path,
        '$name-${DateTime.now().microsecondsSinceEpoch}.csv',
      ));
      await file.writeAsString('\uFEFF$csv\r\n', flush: true);
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('CSV saved'),
          content: SelectableText(file.path),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Close'),
            ),
            FilledButton(
              onPressed: () async {
                try {
                  await Clipboard.setData(ClipboardData(text: csv));
                  if (dialogContext.mounted) Navigator.of(dialogContext).pop();
                  if (mounted) showSnackBar(context, 'CSV copied');
                } catch (_) {
                  if (mounted) showSnackBar(context, 'Could not copy CSV');
                }
              },
              child: const Text('Copy CSV'),
            ),
          ],
        ),
      );
    } catch (_) {
      if (mounted) showSnackBar(context, 'Could not save report');
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }
}
