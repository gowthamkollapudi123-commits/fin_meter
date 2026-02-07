import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fin_meter/models/user_model.dart';
import 'package:fin_meter/models/transaction_model.dart';

class DbService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'users';

  // Update or Create user data
  // Using set with SetOptions(merge: true) allows us to update existing fields
  // or create the document if it doesn't exist, without overwriting other fields.
  Future<void> updateUser(UserModel user) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(user.uid)
          .set(user.toMap(), SetOptions(merge: true));
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  // Get user data
  Future<UserModel?> getUser(String uid) async {
    try {
      final doc = await _firestore.collection(_collection).doc(uid).get();
      if (doc.exists && doc.data() != null) {
        return UserModel.fromMap(doc.data()!);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get user: $e');
    }
  }

  // Add Transaction
  Future<void> addTransaction(TransactionModel transaction) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(transaction.userId)
          .collection('transactions')
          .doc(transaction.id)
          .set(transaction.toMap());
    } catch (e) {
      throw Exception('Failed to add transaction: $e');
    }
  }

  // Stream Transactions
  Stream<List<TransactionModel>> transactionStream(String uid) {
    return _firestore
        .collection(_collection)
        .doc(uid)
        .collection('transactions')
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return TransactionModel.fromMap(doc.data());
          }).toList();
        });
  }

  // Delete Transaction
  Future<void> deleteTransaction(String uid, String transactionId) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(uid)
          .collection('transactions')
          .doc(transactionId)
          .delete();
    } catch (e) {
      throw Exception('Failed to delete transaction: $e');
    }
  }
}
