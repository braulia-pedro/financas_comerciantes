import 'package:flutter/material.dart';
import '../../controllers/transaction_controller.dart';
import '../../models/transaction_model.dart';

class TransactionsListPage extends StatelessWidget {
  TransactionsListPage({super.key});
  final _controller = TransactionController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Histórico de Transações")),
      body: StreamBuilder<List<TransactionModel>>(
        stream: _controller.userTransactions,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final txs = snapshot.data!;
          if (txs.isEmpty) return const Center(child: Text("Nenhuma transação registrada."));
          return ListView.builder(
            itemCount: txs.length,
            itemBuilder: (context, i) {
              final tx = txs[i];
              return ListTile(
                leading: Icon(tx.type == "entrada" ? Icons.arrow_downward : Icons.arrow_upward,
                    color: tx.type == "entrada" ? Colors.green : Colors.red),
                title: Text(tx.description),
                subtitle: Text("${tx.method} - ${tx.date.toLocal()}"),
                trailing: Text("Kz ${tx.amount.toStringAsFixed(2)}"),
              );
            },
          );
        },
      ),
    );
  }
}