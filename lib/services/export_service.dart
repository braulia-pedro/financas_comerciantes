import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:csv/csv.dart';
import '../models/transaction_model.dart';

class ExportService {
  /// Exportar para CSV
  static Future<File> exportToCSV(List<TransactionModel> txs) async {
    List<List<dynamic>> rows = [
      ["Descrição", "Valor", "Tipo", "Método", "Data"]
    ];
    for (var t in txs) {
      rows.add([t.description, t.amount, t.type, t.method, t.date.toIso8601String()]);
    }
    String csv = const ListToCsvConverter().convert(rows);
    final dir = await getApplicationDocumentsDirectory();
    final file = File("${dir.path}/transacoes.csv");
    return file.writeAsString(csv);
  }

  /// Exportar para PDF
  static Future<File> exportToPDF(List<TransactionModel> txs) async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Table.fromTextArray(
            headers: ["Descrição", "Valor", "Tipo", "Método", "Data"],
            data: txs.map((t) => [
              t.description,
              t.amount.toStringAsFixed(2),
              t.type,
              t.method,
              t.date.toIso8601String(),
            ]).toList(),
          );
        },
      ),
    );
    final dir = await getApplicationDocumentsDirectory();
    final file = File("${dir.path}/transacoes.pdf");
    return file.writeAsBytes(await pdf.save());
  }
}