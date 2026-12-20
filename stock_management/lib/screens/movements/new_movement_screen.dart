import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/product_provider.dart';
import '../../providers/transaction_provider.dart';
import '../../utils/app_theme.dart';
import '../../utils/message.dart';
import '../../widgets/rounded_screen.dart';
import '../../widgets/inventory_selection_field.dart';

enum _MovementType { incoming, outgoing }

class NewMovementScreen extends ConsumerStatefulWidget {
  const NewMovementScreen({super.key});

  @override
  ConsumerState<NewMovementScreen> createState() => _NewMovementScreenState();
}

class _NewMovementScreenState extends ConsumerState<NewMovementScreen> {
  final _formKey = GlobalKey<FormState>();
  final _quantity = TextEditingController(text: '1');
  final _note = TextEditingController();
  int? _productId;
  _MovementType _type = _MovementType.incoming;
  bool _saving = false;

  @override
  void dispose() {
    _quantity.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final productId = _productId;
    if (_saving ||
        _formKey.currentState?.validate() != true ||
        productId == null) {
      return;
    }

    setState(() => _saving = true);
    try {
      final note = _note.text.trim();
      await ref.read(transactionsProvider.notifier).addMovement(
            productId: productId,
            type: _type == _MovementType.incoming ? 'IN' : 'OUT',
            quantity: int.parse(_quantity.text.trim()),
            note: note.isEmpty ? null : note,
          );
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showSnackBar(context,
          error is FormatException ? error.message : 'Could not save movement');
      return;
    }

    if (!mounted) return;
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final products = ref.watch(productsProvider);
    return PopScope(
      canPop: !_saving,
      child: Stack(
        children: [
          Scaffold(
            backgroundColor: AppColors.primary,
            appBar: AppBar(
              title: const Text('New Movement'),
            ),
            body: RoundedScreenBody(
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    products.when(
                      loading: () => const LinearProgressIndicator(),
                      error: (error, stackTrace) => TextButton(
                        onPressed: () => ref.invalidate(productsProvider),
                        child: const Text('Could not load products · Retry'),
                      ),
                      data: (items) {
                        return InventorySelectionField(
                          label: 'Product *',
                          title: 'Select a product',
                          searchHint: 'Search product',
                          emptyHint: 'Add a product first',
                          icon: Icons.inventory_2_outlined,
                          selectedId: _productId,
                          options: [
                            for (final item in items)
                              InventoryOption(
                                  id: item.id,
                                  name: item.name,
                                  detail: '${item.stock} units'),
                          ],
                          onSelected: (id) => setState(() => _productId = id),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    const Text('Type *'),
                    const SizedBox(height: 6),
                    SegmentedButton<_MovementType>(
                      segments: const [
                        ButtonSegment(
                          value: _MovementType.incoming,
                          icon: Icon(Icons.arrow_downward),
                          label: Text('Entry'),
                        ),
                        ButtonSegment(
                          value: _MovementType.outgoing,
                          icon: Icon(Icons.arrow_upward),
                          label: Text('Exit'),
                        ),
                      ],
                      selected: {_type},
                      onSelectionChanged: (values) =>
                          setState(() => _type = values.first),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _quantity,
                      keyboardType: TextInputType.number,
                      decoration: _decoration('Quantity *'),
                      validator: (value) {
                        final quantity = int.tryParse(value?.trim() ?? '');
                        return quantity == null ||
                                quantity < 1 ||
                                quantity > 2147483647
                            ? 'Enter a valid quantity greater than zero'
                            : null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _note,
                      maxLines: 3,
                      decoration: _decoration('Note'),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text('Cancel'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed:
                                _saving || products.value?.isNotEmpty != true
                                    ? null
                                    : _save,
                            icon: const Icon(Icons.save_outlined),
                            label: const Text('Save'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_saving)
            const Positioned.fill(
              child: ModalBarrier(dismissible: false, color: Colors.black45),
            ),
          if (_saving) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }

  InputDecoration _decoration(String label) => InputDecoration(
        labelText: label,
        filled: true,
        fillColor: AppColors.cardBg,
        border: const OutlineInputBorder(),
      );
}
