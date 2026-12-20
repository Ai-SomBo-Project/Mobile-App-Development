import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/transaction_model.dart';
import '../services/transaction_service.dart';
import 'product_provider.dart';

class _TransactionsNotifier extends AsyncNotifier<List<TransactionModel>> {
  @override
  Future<List<TransactionModel>> build() {
    return TransactionService.getTransaction();
  }

  Future<void> addMovement({
    required int productId,
    required String type,
    required int quantity,
    String? note,
  }) async {
    await TransactionService.createTransaction(
      productId: productId,
      type: type,
      qty: quantity,
      note: note,
    );
    // A successful movement changes both history and product stock.
    ref.invalidate(productsProvider);
    ref.invalidateSelf();
  }
}

//Load stock movments from laravel
final transactionsProvider =
    AsyncNotifierProvider<_TransactionsNotifier, List<TransactionModel>>(
        _TransactionsNotifier.new);
