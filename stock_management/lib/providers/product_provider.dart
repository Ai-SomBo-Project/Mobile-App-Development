import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../models/product_model.dart';
import '../services/product_service.dart';
import 'transaction_provider.dart';

class _ProductsNotifier extends AsyncNotifier<List<ProductModel>> {
  @override
  Future<List<ProductModel>> build() {
    return ProductService.getProduct();
  }

  Future<void> saveProduct({
    int? id,
    required int categoryId,
    required String name,
    required String description,
    required double price,
    required int? stock,
    XFile? photo,
  }) async {
    if (id == null) {
      await ProductService.createProduct(
        categoryId: categoryId,
        name: name,
        description: description,
        price: price,
        stock: stock ?? 0,
        photo: photo,
      );
    } else {
      await ProductService.updateProduct(
        id: id,
        categoryId: categoryId,
        name: name,
        description: description,
        price: price,
        stock: stock,
        photo: photo,
      );
      ref.invalidate(transactionsProvider);
    }
    // Reload the list only after Laravel saves the product.
    ref.invalidateSelf();
  }

  Future<void> deleteProduct(int id) async {
    await ProductService.deleteProduct(id);
    // Laravel also deletes stock movements linked to this product.
    ref.invalidate(transactionsProvider);
    ref.invalidateSelf();
  }
}

final productsProvider =
    AsyncNotifierProvider<_ProductsNotifier, List<ProductModel>>(
        _ProductsNotifier.new);
