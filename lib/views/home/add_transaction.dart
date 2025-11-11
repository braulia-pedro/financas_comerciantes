import 'package:flutter/material.dart';
import '../../controllers/transaction_controller.dart';

class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  final _controller = TransactionController();
  final _descCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  String _type = "entrada";
  String _method = "Pix";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Adicionar Transação")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _descCtrl, decoration: const InputDecoration(labelText: "Descrição")),
            TextField(controller: _amountCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Valor")),
            DropdownButton<String>(
              value: _type,
              onChanged: (v) => setState(() => _type = v!),
              items: const [
                DropdownMenuItem(value: "entrada", child: Text("Entrada")),
                DropdownMenuItem(value: "saida", child: Text("Saída")),
              ],
            ),
            DropdownButton<String>(
              value: _method,
              onChanged: (v) => setState(() => _method = v!),
              items: const [
                DropdownMenuItem(value: "Pix", child: Text("Pix")),
                DropdownMenuItem(value: "Cartão", child: Text("Cartão")),
                DropdownMenuItem(value: "Dinheiro", child: Text("Dinheiro")),
                DropdownMenuItem(value: "Ifood", child: Text("iFood")),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final amount = double.tryParse(_amountCtrl.text) ?? 0;
                await _controller.addTransaction(_descCtrl.text, amount, _type, _method);
                if (mounted) Navigator.pop(context);
              },
              child: const Text("Salvar"),
            ),
          ],
        ),
      ),
    );
  }
}