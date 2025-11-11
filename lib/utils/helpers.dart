import '../models/transaction_model.dart';

class Helpers {
  static double calcularSaldo(List<TransactionModel> txs) {
    double entrada = txs.where((t) => t.type == "entrada").fold(0, (sum, t) => sum + t.amount);
    double saida = txs.where((t) => t.type == "saida").fold(0, (sum, t) => sum + t.amount);
    return entrada - saida;
  }
}