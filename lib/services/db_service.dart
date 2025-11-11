import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/transaction_model.dart';

class DbService {
  final _db = FirebaseFirestore.instance;

  Future<void> addTransaction(String uid, TransactionModel tx) async {
    await _db.collection("users").doc(uid).collection("transactions").doc(tx.id).set(tx.toMap());
  }

  Stream<List<TransactionModel>> getTransactions(String uid) {
    return _db
        .collection("users")
        .doc(uid)
        .collection("transactions")
        .orderBy("date", descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => TransactionModel.fromMap(doc.data())).toList());
  }
}