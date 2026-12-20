import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/category_model.dart';
import '../models/product_model.dart';
import '../models/transaction_model.dart';
import 'categories_provider.dart';
import 'product_provider.dart';
import 'transaction_provider.dart';

final inventoryOverviewProvider =
    FutureProvider<InventoryOverview>((ref) async {
  final (products, categories, movements) = await (
    ref.watch(productsProvider.future),
    ref.watch(categoriesProvider.future),
    ref.watch(transactionsProvider.future),
  ).wait;
  return InventoryOverview(products, categories, movements);
});

class InventoryOverview {
  InventoryOverview(this.products, this.categories, this.movements);

  final List<ProductModel> products;
  final List<CategoryModel> categories;
  final List<TransactionModel> movements;

  late final int units = products.fold(0, (total, item) => total + item.stock);
  late final double value =
      products.fold(0.0, (total, item) => total + item.price * item.stock);
  double get averageUnitValue => units == 0 ? 0 : value / units;

  ProductModel? get mostValuableProduct {
    ProductModel? best;
    for (final product in products) {
      if (product.stock <= 0) continue;
      if (best == null ||
          product.price * product.stock > best.price * best.stock) {
        best = product;
      }
    }
    return best;
  }

  List<CategorySummary> get categorySummaries {
    final names = {
      for (final category in categories) category.id: category.name
    };
    final summaries = <int, CategorySummary>{};
    for (final product in products) {
      final group = summaries.putIfAbsent(
        product.categoryId,
        () => CategorySummary(
          names[product.categoryId] ??
              product.category?.name ??
              'Uncategorized',
        ),
      );
      group.products++;
      group.units += product.stock;
      group.value += product.price * product.stock;
    }
    return summaries.values.toList()
      ..sort((a, b) {
        final byValue = b.value.compareTo(a.value);
        return byValue == 0 ? a.name.compareTo(b.name) : byValue;
      });
  }
}

class CategorySummary {
  CategorySummary(this.name);

  final String name;
  int products = 0;
  int units = 0;
  double value = 0;
}
