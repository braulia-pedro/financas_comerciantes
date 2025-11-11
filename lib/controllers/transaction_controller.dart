import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/transaction_model.dart';
import '../services/db_service.dart';
import '../services/auth_service.dart';
import '../services/export_service.dart';
import '../utils/helpers.dart';

class TransactionController extends ChangeNotifier {
  final DbService _dbService = DbService();
  final AuthService _authService = AuthService();
  List<TransactionModel> transactions = [];

  Stream<List<TransactionModel>> get userTransactions {
    final uid = _authService.currentUser?.uid;
    if (uid == null) return const Stream.empty();
    return _dbService.getTransactions(uid);
  }

  Future<void> addTransaction(
      String description, double amount, String type, String method) async {
    final uid = _authService.currentUser?.uid;
    if (uid == null) return;
    final newTx = TransactionModel(
      id: const Uuid().v4(),
      description: description,
      amount: amount,
      type: type,
      method: method,
      date: DateTime.now(),
    );
    await _dbService.addTransaction(uid, newTx);
  }

  double calcularSaldo(List<TransactionModel> txs) {
    return Helpers.calcularSaldo(txs);
  }

  Future<void> exportarCSV(List<TransactionModel> txs) async {
    await ExportService.exportToCSV(txs);
  }

  Future<void> exportarPDF(List<TransactionModel> txs) async {
    await ExportService.exportToPDF(txs);
  }
}