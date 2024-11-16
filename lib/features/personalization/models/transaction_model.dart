// import 'package:cloud_firestore/cloud_firestore.dart';

// class TransactionModel {
//   final String userId; // Reference to the user
//   final String transactionId;
//   final String billCode;
//   final String paymentStatus;
//   final Timestamp timestamp;

//   TransactionModel({
//     required this.userId,
//     required this.transactionId,
//     required this.billCode,
//     required this.paymentStatus,
//     required this.timestamp,
//   });

//   Map<String, dynamic> toJson() {
//     return {
//       'UserId': userId,
//       'TransactionId': transactionId,
//       'BillCode': billCode,
//       'PaymentStatus': paymentStatus,
//       'Timestamp': timestamp,
//     };
//   }

//   factory TransactionModel.fromMap(Map<String, dynamic> data) {
//     return TransactionModel(
//       userId: data['UserId'],
//       transactionId: data['TransactionId'],
//       billCode: data['BillCode'],
//       paymentStatus: data['PaymentStatus'],
//       timestamp: data['Timestamp'],
//     );
//   }
// }
