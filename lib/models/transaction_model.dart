class TransactionModel {
  final String id;
  final String description;
  final double amount;
  final String type; // entrada | saída
  final String method; // Pix, Cartão, Dinheiro...
  final DateTime date;

  TransactionModel({
    required this.id,
    required this.description,
    required this.amount,
    required this.type,
    required this.method,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "description": description,
      "amount": amount,
      "type": type,
      "method": method,
      "date": date.toIso8601String(),
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map["id"],
      description: map["description"],
      amount: map["amount"] + 0.0,
      type: map["type"],
      method: map["method"],
      date: DateTime.parse(map["date"]),
    );
  }
}