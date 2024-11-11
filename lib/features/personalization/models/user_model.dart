// lib/models/user_model.dart

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:swiftpark_new/utils/constants/enums.dart';
import 'package:swiftpark_new/utils/formatter/formatter.dart';

class UserModel {
  final String id;
  String firstname;
  String lastname;
  final String email;
  String phoneNumber;
  String username;
  String plateNumber;
  String profilePicture;
  SessionStage sessionStage; // New: To track parking session stage
  bool validated; // New: To track validation status
  Timestamp?
      lastSessionUpdate; // New: To record time-related events, like last session update
  int elapsedTime;
  double amountDue;
  // Constructor for UserModel
  // Fields for storing the latest transaction
  String? paymentStatus;
  String? transactionId;
  String? billCode;
  UserModel({
    required this.id,
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.phoneNumber,
    required this.username,
    required this.plateNumber,
    required this.profilePicture,
    this.sessionStage = SessionStage.outside,
    this.validated = false,
    this.lastSessionUpdate,
    this.elapsedTime = 0,
    this.amountDue = 0.0,
    this.paymentStatus,
    this.transactionId,
    this.billCode,
  });

  // Helper function to get the full name
  String get fullName => '$firstname $lastname';

  // Helper function to format phone number
  String get formattedPhoneNo => SwiftFormatter.formatPhoneNumber(phoneNumber);

  // Static function to split full name into first and last name
  static List<String> nameParts(fullName) => fullName.split(' ');

  // Static function to generate a username from the full name
  static String generateUsername(fullName) {
    List<String> nameParts = fullName.split(' ');
    String firstname = nameParts[0].toLowerCase();
    String lastname = nameParts.length > 1 ? nameParts[1].toLowerCase() : '';
    return '$firstname$lastname';
  }

  // Static function to create an empty user model
  static UserModel empty() => UserModel(
        id: '',
        firstname: '',
        lastname: '',
        email: '',
        phoneNumber: '',
        username: '',
        plateNumber: '',
        profilePicture: '',
        sessionStage: SessionStage.outside,
        validated: false,
      );

  // Convert UserModel to JSON for saving to Firestore
  Map<String, dynamic> toJson() {
    return {
      'Firstname': firstname,
      'Lastname': lastname,
      'Username': username,
      'Email': email,
      'PhoneNumber': phoneNumber,
      'PlateNumber': plateNumber,
      'ProfilePicture': profilePicture,
      'SessionStage': sessionStage.toString().split('.').last,
      'Validated': validated,
      'LastSessionUpdate': lastSessionUpdate,
      'ElapsedTime': elapsedTime,
      'AmountDue': amountDue,
      'PaymentStatus': paymentStatus,
      'TransactionId': transactionId,
      'BillCode': billCode,
    };
  }

  // Factory function to create a user model from a Firestore document snapshot
  factory UserModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data != null) {
      return UserModel(
        id: document.id,
        firstname: data['Firstname'] ?? '',
        lastname: data['Lastname'] ?? '',
        username: data['Username'] ?? '',
        email: data['Email'] ?? '',
        phoneNumber: data['PhoneNumber'] ?? '',
        plateNumber: data['PlateNumber'] ?? '',
        profilePicture: data['ProfilePicture'] ?? '',
        sessionStage: _stringToSessionStage(data['SessionStage'] ?? 'outside'),
        validated: data['Validated'] ?? false,
        lastSessionUpdate: data['LastSessionUpdate'],
        elapsedTime: data['ElapsedTime'] ?? 0,
        amountDue: (data['AmountDue'] ?? 0.0).toDouble(),
      );
    } else {
      throw Exception('Document data is null');
    }
  }

  // Helper method to convert string to SessionStage enum
  static SessionStage _stringToSessionStage(String stage) {
    return SessionStage.values.firstWhere(
      (e) => e.toString().split('.').last == stage,
      orElse: () => SessionStage.outside,
    );
  }

  // Method to update elapsed time (if necessary for UI)
  void updateElapsedTime(DateTime entryTime) {
    final currentTime = DateTime.now();
    elapsedTime = currentTime.difference(entryTime).inMinutes;
  }

// Method to create a UserModel instance from a Map
  factory UserModel.fromMap(Map<String, dynamic> data,
      [String documentId = '']) {
    return UserModel(
      id: documentId,
      firstname: data['Firstname'] ?? '',
      lastname: data['Lastname'] ?? '',
      username: data['Username'] ?? '',
      email: data['Email'] ?? '',
      phoneNumber: data['PhoneNumber'] ?? '',
      plateNumber: data['PlateNumber'] ?? '',
      profilePicture: data['ProfilePicture'] ?? '',
      sessionStage: _stringToSessionStage(data['SessionStage'] ?? 'outside'),
      validated: data['Validated'] ?? false,
      lastSessionUpdate: data['LastSessionUpdate'],
      elapsedTime: data['ElapsedTime'] ?? 0,
      amountDue: (data['AmountDue'] ?? 0.0).toDouble(),
    );
  }
}
