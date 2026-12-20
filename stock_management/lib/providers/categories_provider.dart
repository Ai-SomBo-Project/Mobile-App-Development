import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/category_model.dart';
import '../services/category_service.dart';
import 'product_provider.dart';
import 'transaction_provider.dart';

class _CategoriesNotifier extends AsyncNotifier<List<CategoryModel>> {
  @override
  Future<List<CategoryModel>> build() {
    return CategoryService.getCategories();
  }

  Future<void> addCategory(String name) async{
    await CategoryService.createCategory( name);
    ref.invalidateSelf();
  }
  Future<void> updateCategory(int id, String name) async {
  await CategoryService.updateCategory(id, name);
  ref.invalidateSelf();
}
Future<void> deleteCategory(int id) async {
  await CategoryService.deleteCategory(id);
  // Invalidate productsProvider to refresh product data because products may be related to the deleted category.
  ref.invalidate(productsProvider);
  // Invalidate transactionsProvider to refresh transaction databecause transactions may be related to the deleted category.
  ref.invalidate(transactionsProvider);
  // Invalidate the current provider to reload category data.
  ref.invalidateSelf();
}
}

final categoriesProvider =
    AsyncNotifierProvider<_CategoriesNotifier, List<CategoryModel>>(
        _CategoriesNotifier.new);
