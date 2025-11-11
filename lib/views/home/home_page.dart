import 'package:flutter/material.dart';
import '../../controllers/transaction_controller.dart';
import '../../models/transaction_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TransactionController();

    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: StreamBuilder<List<TransactionModel>>(
        stream: controller.userTransactions,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final txs = snapshot.data!;
          final saldo = controller.calcularSaldo(txs);

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text("💰 Saldo Atual: Kz ${saldo.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      icon: const Icon(Icons.file_download),
                      label: const Text("Exportar CSV"),
                      onPressed: () async {
                        await controller.exportarCSV(txs);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Arquivo CSV exportado!")));
                        }
                      },
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.picture_as_pdf),
                      label: const Text("Exportar PDF"),
                      onPressed: () async {
                        await controller.exportarPDF(txs);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Arquivo PDF exportado!")));
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}