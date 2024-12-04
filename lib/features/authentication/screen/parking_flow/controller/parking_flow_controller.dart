import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:swiftpark_new/features/personalization/models/transaction_model.dart';
import 'package:uni_links/uni_links.dart';
import 'package:swiftpark_new/features/authentication/screen/generate_qr.dart/generate_qr_code.dart';
import 'package:swiftpark_new/features/authentication/screen/parking_time/parking_time.dart';
import 'package:swiftpark_new/features/authentication/screen/payment_success_screen/payment_success_screen.dart';
import 'package:swiftpark_new/features/authentication/screen/parking_time/service/parking_time_service.dart';
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';
import 'package:swiftpark_new/utils/constants/enums.dart';

class ParkingFlowController extends GetxController {
  var currentStep = 0.obs;
  var sessionStage = SessionStage.outside.obs;
  final logger = Logger();
  final controller = UserController.instance;
  StreamSubscription<DocumentSnapshot>? _sessionSubscription;
  StreamSubscription? _deepLinkSubscription;

  final ParkingTimerService timerService = Get.find<ParkingTimerService>();

  @override
  void onInit() {
    super.onInit();
    logger
        .i("Initial Stage: ${sessionStage.value}, Step: ${currentStep.value}");
    listenToSessionChanges();
    _initDeepLinkListener();
  }

  void _initDeepLinkListener() {
    logger.d("_initDeepLinkListener is running");

    _deepLinkSubscription = uriLinkStream.listen(
      (Uri? uri) {
        if (uri != null) {
          logger.d("Deep link received: $uri");
          _handleDeepLink(uri);
        } else {
          logger.d("Deep link is null");
        }
      },
      onError: (error) {
        logger.e("Failed to receive deep link: $error");
      },
    );
  }

  Future<void> _handleDeepLink(Uri uri) async {
    logger.d("_handleDeepLink called with uri: $uri");

    if (uri.toString().startsWith('swiftpark://payment-success')) {
      // Use null-aware operators and default values
      final statusId = uri.queryParameters['status_id'] ??
          ''; // Default to empty string if null
      final msg =
          uri.queryParameters['msg'] ?? ''; // Default to empty string if null

      if (statusId == '1' && msg == 'ok') {
        logger.d("Payment successful, updating session to paid.");

        // Store the transaction before updating the session
        await storeTransaction(statusId, msg); // Store transaction here

        await _updateSessionToPaid(); // Then update session to "paid"
      } else {
        logger.e(
            "Payment failed or invalid response. Status ID: $statusId, Message: $msg");
        Get.snackbar("Payment Failed",
            "Transaction was not successful. Please try again.");
      }
    } else {
      logger.d("Unrecognized deep link received: $uri");
    }
  }

  void listenToSessionChanges() {
    logger.d("listenToSessionChanges is running");

    final userId = controller.user.value.id;
    if (userId.isEmpty) {
      logger.e("User ID is empty. Cannot listen to Firestore changes.");
      return;
    }

    _sessionSubscription = FirebaseFirestore.instance
        .collection('Users')
        .doc(userId)
        .snapshots()
        .listen(
      (snapshot) {
        if (snapshot.exists) {
          final data = snapshot.data() as Map<String, dynamic>;
          updateSessionStage(data['SessionStage'] ?? 'outside');
        } else {
          logger.e("User document does not exist in Firestore.");
        }
      },
      onError: (error) {
        logger.e("Error listening to Firestore document: $error");
      },
    );
  }

  void updateSessionStage(String newStage) {
    switch (newStage) {
      case 'inside':
        sessionStage.value = SessionStage.inside;
        currentStep.value = 1;
        timerService.startElapsedTimeTimer();
        break;
      case 'paid':
        sessionStage.value = SessionStage.paid;
        currentStep.value = 2;
        timerService.stopElapsedTimeTimer();
        timerService.resetElapsedTime();
        break;
      case 'outside':
        sessionStage.value = SessionStage.outside;
        currentStep.value = 0;
        timerService.stopElapsedTimeTimer();
        timerService.resetElapsedTime();
        break;
      default:
        sessionStage.value = SessionStage.outside;
        currentStep.value = 0;
        timerService.stopElapsedTimeTimer();
    }

    logger.i("Session Stage updated to: $sessionStage");
    logger.i("Current Step updated to: $currentStep");
  }

  Future<void> _updateSessionToPaid() async {
    logger.d("_updateSessionToPaid is running");

    final userId = controller.user.value.id;
    if (userId.isEmpty) {
      logger.e("User ID is empty. Cannot update Firestore.");
      return;
    }

    try {
      await FirebaseFirestore.instance
          .collection('Users')
          .doc(userId)
          .update({'SessionStage': 'paid'});
      logger.i("Session stage updated to 'paid' in Firebase.");
      updateSessionStage('paid');

      await Future.delayed(const Duration(milliseconds: 500));
      logger.d("Navigating to PaymentSuccessScreen...");
    } catch (e) {
      logger.e("Error updating session stage to 'paid': $e");
    }
  }

  Future<void> storeTransaction(String statusId, String msg) async {
    final userId = controller.user.value.id;
    if (userId.isEmpty) {
      logger.e("User ID is empty. Cannot store transaction.");
      return;
    }

    try {
      // Generate a unique transaction ID
      final transactionId = TransactionModel.generateTransactionId();
      final amount = timerService
          .calculateCurrentPayment(); // This calculates based on elapsedTime

      // Create a TransactionModel instance with Firestore's server timestamp
      TransactionModel transaction = TransactionModel(
        transactionId: transactionId,
        userId: userId,
        amount: amount,
        statusId: statusId,
        message: msg,
        timestamp: Timestamp
            .now(), // Use Timestamp.now() instead of FieldValue.serverTimestamp()
      );

      // Store transaction details in Firestore
      await FirebaseFirestore.instance
          .collection('Transactions')
          .add(transaction.toJson());

      logger.i("Transaction stored in Firestore.");
    } catch (e) {
      logger.e("Error storing transaction: $e");
      Get.snackbar("Error", "Failed to store transaction. Please try again.");
    }
  }

  /// Restart the parking flow, resetting the session
  Future<void> restartFlow() async {
    try {
      final userId = controller.user.value.id;
      if (userId.isEmpty) {
        logger.e("User ID is empty. Cannot restart flow.");
        return;
      }

      // Reset the session stage in Firestore to 'outside'
      await FirebaseFirestore.instance
          .collection('Users')
          .doc(userId)
          .update({'SessionStage': 'outside'});

      currentStep.value = 0;
      sessionStage.value = SessionStage.outside;
      timerService.stopElapsedTimeTimer();
      timerService.resetElapsedTime();

      logger.i(
          "Flow restarted: Stage reset to ${sessionStage.value}, Step reset to ${currentStep.value}");
    } catch (e) {
      logger.e("Error restarting flow: $e");
      Get.snackbar(
          "Error", "Failed to restart parking session. Please try again.");
    }
  }

  List<Widget> get screens => [
        const QRScreen(),
        const ParkingTimeScreen(),
        const PaymentSuccessScreen(),
      ];

  @override
  void onClose() {
    _sessionSubscription?.cancel();
    _deepLinkSubscription?.cancel();
    super.onClose();
  }
}
