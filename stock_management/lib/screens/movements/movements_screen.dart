import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/transaction_model.dart';
import '../../providers/transaction_provider.dart';
import '../../utils/app_theme.dart';
import '../../utils/message.dart';
import '../../widgets/inventory_search_field.dart';
import '../../widgets/rounded_screen.dart';
import 'new_movement_screen.dart';

class MovementsScreen extends ConsumerStatefulWidget {
  const MovementsScreen({super.key});

  @override
  ConsumerState<MovementsScreen> createState() => _MovementsScreenState();
}

class _MovementsScreenState extends ConsumerState<MovementsScreen> {
  String _query = '';

  Future<void> _openForm() async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const NewMovementScreen()),
    );
    if (mounted && saved == true) showSnackBar(context, 'Movement saved');
  }

  @override
  Widget build(BuildContext context) {
    final movements = ref.watch(transactionsProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(title: const Text('Movements')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openForm,
        tooltip: 'New Movement',
        child: const Icon(Icons.add),
      ),
      body: RoundedScreenBody(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: InventorySearchField(
                hintText: 'Search movement',
                onChanged: (value) => setState(() => _query = value),
              ),
            ),
            Expanded(
              child: movements.when(
                data: _buildList,
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stackTrace) => Center(
                  child: TextButton(
                    onPressed: () => ref.invalidate(transactionsProvider),
                    child: const Text('Could not load movements · Retry'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _productName(TransactionModel item) =>
      item.productName ?? 'Product #${item.productId}';

  Widget _buildList(List<TransactionModel> items) {
    final query = _query.trim().toLowerCase();
    final matches = items.where((item) {
      return _productName(item).toLowerCase().contains(query);
    }).toList();
    return RefreshIndicator(
      onRefresh: () async {
        try {
          final refreshed = ref.refresh(transactionsProvider.future);
          await refreshed;
        } catch (_) {
          // The error branch above shows a retry action.
        }
      },
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
        itemCount: matches.isEmpty ? 1 : matches.length,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          if (matches.isEmpty) {
            return Center(
              child: Text(
                  items.isEmpty ? 'No movements yet' : 'No matching movements'),
            );
          }
          return _buildCard(matches[index]);
        },
      ),
    );
  }

  Widget _buildCard(TransactionModel item) {
    final incoming = item.type == 'IN';
    final color = incoming ? AppColors.success : AppColors.error;
    final date = DateTime.tryParse(item.createdAt)?.toLocal();
    final locale = MaterialLocalizations.of(context);
    final timestamp = date == null
        ? item.createdAt
        : '${locale.formatShortDate(date)} '
            '${locale.formatTimeOfDay(TimeOfDay.fromDateTime(date))}';
    return Card(
      color: AppColors.cardBg,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(timestamp,
                      style: const TextStyle(color: AppColors.textGrey)),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    child: Text(incoming ? 'Entry' : 'Exit',
                        style: const TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(_productName(item),
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                Text('${incoming ? '+' : '−'}${item.qty}',
                    style:
                        TextStyle(color: color, fontWeight: FontWeight.bold)),
              ],
            ),
            if (item.note?.trim().isNotEmpty == true) ...[
              const SizedBox(height: 4),
              Text(item.note!,
                  style: const TextStyle(color: AppColors.textGrey)),
            ],
          ],
        ),
      ),
    );
  }
}
