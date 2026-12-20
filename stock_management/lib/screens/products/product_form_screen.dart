import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../models/product_model.dart';
import '../../providers/categories_provider.dart';
import '../../providers/product_provider.dart';
import '../../utils/app_theme.dart';
import '../../utils/message.dart';
import '../../widgets/rounded_screen.dart';
import '../../widgets/inventory_selection_field.dart';

class ProductFormScreen extends ConsumerStatefulWidget {
  const ProductFormScreen({super.key, this.product});

  final ProductModel? product;

  @override
  ConsumerState<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends ConsumerState<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.product?.name);
  late final _quantity =
      TextEditingController(text: '${widget.product?.stock ?? 0}');
  late final _price = TextEditingController(
      text: (widget.product?.price ?? 0).toStringAsFixed(2));
  late final _notes = TextEditingController(text: widget.product?.description);
  late int? _categoryId = widget.product?.categoryId;
  bool _saving = false;
  bool _pickingPhoto = false;
  XFile? _photo;
  Uint8List? _photoBytes;

  Future<void> _pickPhoto() async {
    if (_pickingPhoto || _saving) return;
    setState(() => _pickingPhoto = true);
    try {
      final photo = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 85,
      );
      if (photo == null || !mounted) return;
      if (await photo.length() > 2 * 1024 * 1024) {
        if (mounted) showSnackBar(context, 'Choose a photo up to 2 MB');
        return;
      }
      final bytes = await photo.readAsBytes();
      if (!mounted) return;
      // Keep the file for Save and the bytes for the local preview.
      setState(() {
        _photo = photo;
        _photoBytes = bytes;
      });
    } catch (_) {
      if (mounted) showSnackBar(context, 'Could not open photo');
    } finally {
      if (mounted) setState(() => _pickingPhoto = false);
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _quantity.dispose();
    _price.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || _pickingPhoto || _formKey.currentState?.validate() != true) {
      return;
    }
    final categoryId = _categoryId;
    if (categoryId == null) return;

    final product = widget.product;
    final stock = int.parse(_quantity.text.trim());
    setState(() => _saving = true);
    try {
      await ref.read(productsProvider.notifier).saveProduct(
            id: product?.id,
            categoryId: categoryId,
            name: _name.text.trim(),
            description: _notes.text.trim(),
            price: double.parse(_price.text.trim()),
            photo: _photo,
            // Preserve server stock when the quantity field was left unchanged.
            stock: stock == product?.stock ? null : stock,
          );
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showSnackBar(
        context,
        error is FormatException ? error.message : 'Could not save product',
      );
      return;
    }

    if (!mounted) return;
    setState(() => _saving = false);
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_saving,
      child: Stack(
        children: [
          _buildScaffold(),
          if (_saving)
            const Positioned.fill(
              child: ModalBarrier(dismissible: false, color: Colors.black45),
            ),
          if (_saving) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }

  Widget _buildScaffold() {
    final categories = ref.watch(categoriesProvider);
    final imageUrl = widget.product?.imageUrl?.trim();
    final photoBytes = _photoBytes;
    const photoPlaceholder = Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.add_a_photo_outlined, size: 32),
          SizedBox(height: 8),
          Text('Add Photo'),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        title: Text(widget.product == null ? 'Add Product' : 'Edit Product'),
      ),
      body: RoundedScreenBody(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text('Product Photo'),
              const SizedBox(height: 8),
              InkWell(
                onTap: _pickingPhoto ? null : _pickPhoto,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 150,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: AppColors.cardBg,
                    border: Border.all(color: AppColors.divider),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: photoBytes != null
                      ? Image.memory(
                          photoBytes,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              photoPlaceholder,
                        )
                      : imageUrl == null || imageUrl.isEmpty
                          ? photoPlaceholder
                          : Image.network(
                              imageUrl,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) =>
                                  photoPlaceholder,
                            ),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _name,
                maxLength: 255,
                decoration: _fieldDecoration('Product Name *'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a product name'
                    : null,
              ),
              const SizedBox(height: 12),
              categories.when(
                loading: () => const LinearProgressIndicator(),
                error: (error, stackTrace) => TextButton(
                  onPressed: () => ref.invalidate(categoriesProvider),
                  child: const Text('Could not load categories · Retry'),
                ),
                data: (items) {
                  return InventorySelectionField(
                    label: 'Category *',
                    title: 'Select a category',
                    searchHint: 'Search category',
                    emptyHint: 'Add a category in Settings first',
                    icon: Icons.category_outlined,
                    selectedId: _categoryId,
                    options: [
                      for (final item in items)
                        InventoryOption(id: item.id, name: item.name),
                    ],
                    onSelected: (id) => setState(() => _categoryId = id),
                  );
                },
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _quantity,
                      keyboardType: TextInputType.number,
                      decoration: _fieldDecoration(
                        widget.product == null
                            ? 'Initial stock *'
                            : 'Quantity *',
                      ),
                      validator: (value) {
                        final stock = int.tryParse(value?.trim() ?? '');
                        return stock == null || stock < 0
                            ? 'Enter a positive or zero quantity'
                            : null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _price,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: _fieldDecoration('Price *'),
                      validator: (value) {
                        final price = double.tryParse(value?.trim() ?? '');
                        return price == null || !price.isFinite || price < 0
                            ? 'Enter a valid price'
                            : null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _notes,
                maxLines: 3,
                decoration: _fieldDecoration('Notes'),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed:
                          _saving ? null : () => Navigator.of(context).pop(),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed:
                          _saving || _pickingPhoto || !categories.hasValue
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
    );
  }

  InputDecoration _fieldDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: AppColors.cardBg,
      border: const OutlineInputBorder(),
    );
  }
}
