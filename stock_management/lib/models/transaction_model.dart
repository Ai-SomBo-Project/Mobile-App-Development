class TransactionModel {
  final int id;
  final int productId;
  final String type;
  final int qty;
  final String? note;
  final String createdAt;
  final String? productName;

  //Contructor
  TransactionModel(
      {required this.id,
      required this.productId,
      required this.type,
      required this.qty,
      this.note,
      required this.createdAt,
      this.productName});

  //Convert JSON from Laravel API into transactionModel
  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
        id: json['id'],
        productId: json['product_id'],
        type: json['type'],
        qty: json['qty'],
        note: json['note'],
        createdAt: json['created_at'] ?? json['createdAt'] ?? '',
        productName: json['product'] != null ? json['product']['name'] : null);
  }
}
