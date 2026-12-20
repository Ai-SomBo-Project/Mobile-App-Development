import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:stock_management/models/transaction_model.dart';
import 'api_config.dart';

class TransactionService {
  //Get all stock transactions as typed TransactionModel list
  static Future<List<TransactionModel>> getTransaction() async {
    final response =
        await http.get(Uri.parse('${ApiConfig.baseUrl}/transactions'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((json) => TransactionModel.fromJson(json)).toList();
    }
    throw Exception('Failed to load transactions');
  }

  //Create a stock transaction (IN or OUT)
  static Future<void> createTransaction(
      {required int productId,
      required String type,
      required int qty,
      String? note}) async {
    final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/transactions'),
        headers: ApiConfig.headers,
        body: jsonEncode(
            {'product_id': productId, 'type': type, 'qty': qty, 'note': note}));
    if (response.statusCode != 201) {
      if (response.statusCode == 400) {
        throw const FormatException('Insufficient stock');
      }
      if (response.statusCode == 422) {
        throw const FormatException('Check the product and quantity.');
      }
      throw Exception('Failed to create transaction');
    }
  }
}
