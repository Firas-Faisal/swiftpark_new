import 'package:cloud_firestore/cloud_firestore.dart';

class TransactionModel {
  final String transactionId;
  final String userId;
  final double amount;
  final String statusId;
  final String message;
  final Timestamp timestamp;

  TransactionModel({
    required this.transactionId,
    required this.userId,
    required this.amount,
    required this.statusId,
    required this.message,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'transactionId': transactionId,
      'userId': userId,
      'amount': amount,
      'statusId': statusId,
      'message': message,
      'timestamp': timestamp,
    };
  }

  // Factory function to create a TransactionModel instance from a Firestore document snapshot
  factory TransactionModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    if (data != null) {
      return TransactionModel(
        transactionId: data['TransactionId'],
        userId: data['UserId'],
        amount: (data['Amount'] ?? 0.0).toDouble(),
        statusId: data['StatusId'],
        message: data['Message'],
        timestamp: data[
            'Timestamp'], // Firestore will handle the Timestamp conversion automatically
      );
    } else {
      throw Exception('Document data is null');
    }
  }

  // Static function to generate a unique transaction ID (for example using the current time)
  static String generateTransactionId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}
