import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../controllers/transaction_controller.dart';
import '../../../models/transaction_model.dart';


class ReportsPage extends StatelessWidget {
  ReportsPage({super.key});
  final _controller = TransactionController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Relatórios")),
      body: StreamBuilder<List<TransactionModel>>(
        stream: _controller.userTransactions,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final txs = snapshot.data!;
          if (txs.isEmpty) return const Center(child: Text("Nenhum dado disponível"));

          // Agrupar valores
          final totalEntrada = txs
              .where((t) => t.type == "entrada")
              .fold<double>(0, (sum, t) => sum + t.amount);
          final totalSaida = txs
              .where((t) => t.type == "saida")
              .fold<double>(0, (sum, t) => sum + t.amount);

          final porMetodo = <String, double>{};
          for (var t in txs) {
            porMetodo[t.method] = (porMetodo[t.method] ?? 0) + t.amount;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text("📊 Entradas vs Saídas", style: TextStyle(fontSize: 18)),
                const SizedBox(height: 200, child: _EntradaSaidaChart()),
                const SizedBox(height: 20),
                const Text("💳 Distribuição por Método", style: TextStyle(fontSize: 18)),
                SizedBox(
                  height: 300,
                  child: PieChart(
                    PieChartData(
                      sections: porMetodo.entries.map((e) {
                        return PieChartSectionData(
                          title: e.key,
                          value: e.value,
                          radius: 100,
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "Resumo: Entrada Kz ${totalEntrada.toStringAsFixed(2)} | "
                  "Saída Kz ${totalSaida.toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

class _EntradaSaidaChart extends StatelessWidget {
  const _EntradaSaidaChart();

  @override
  Widget build(BuildContext context) {
    final spotsEntrada = [
      const FlSpot(0, 200),
      const FlSpot(1, 300),
      const FlSpot(2, 500),
    ];
    final spotsSaida = [
      const FlSpot(0, 100),
      const FlSpot(1, 200),
      const FlSpot(2, 150),
    ];

    return LineChart(
      LineChartData(
        titlesData: FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(spots: spotsEntrada, isCurved: true, color: Colors.green),
          LineChartBarData(spots: spotsSaida, isCurved: true, color: Colors.red),
        ],
      ),
    );
  }
}