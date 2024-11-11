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

    // Initialize the deep link listener
    _initDeepLinkListener();
  }

  /// Initialize deep link listener
  void _initDeepLinkListener() {
    logger.d("_initDeepLinkListener is running");

    // Ensure that the listener is subscribed to the correct stream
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

    // Handle the case where the app was launched via a deep link
    _handleInitialDeepLink();
  }

  Future<void> _handleInitialDeepLink() async {
    try {
      final String? initialLink =
          await getInitialLink(); // Get the initial deep link as String
      if (initialLink != null) {
        final Uri? initialUri =
            Uri.tryParse(initialLink); // Convert String to Uri
        if (initialUri != null) {
          logger.d("App launched with deep link: $initialUri");
          _handleDeepLink(initialUri);
        } else {
          logger.d("Invalid URI format: $initialLink");
        }
      } else {
        logger.d("No initial deep link found");
      }
    } catch (e) {
      logger.e("Error handling initial deep link: $e");
    }
  }

  /// Handles the deep link processing
  Future<void> _handleDeepLink(Uri uri) async {
    logger.d("_handleDeepLink called with uri: $uri");

    // Check if the deep link is a valid payment success link
    if (uri.toString().startsWith('swiftpark://payment-success')) {
      // Extract query parameters
      final statusId = uri.queryParameters['status_id'];
      final billCode = uri.queryParameters['billcode'];
      final orderId = uri.queryParameters['order_id'];
      final msg = uri.queryParameters['msg'];
      final transactionId = uri.queryParameters['transaction_id'];

      // Log the parameters for debugging
      logger.d(
          "Deep link parameters: status_id=$statusId, billcode=$billCode, order_id=$orderId, msg=$msg, transaction_id=$transactionId");

      // Check the status and proceed accordingly
      if (statusId == '1' && msg == 'ok') {
        logger.d("Payment successful, updating session to paid.");
        await _saveTransaction(
          userId: controller.user.value.id,
          transactionId: transactionId!,
          billCode: billCode!,
          paymentStatus: 'Success',
        );

        // Update UserModel with recent transaction details
        await _updateUserWithTransaction(
          transactionId: transactionId,
          billCode: billCode,
          paymentStatus: 'Success',
        );
        // Update session to 'paid' in Firestore
        await _updateSessionToPaid();

        // Optionally, perform any other actions with the data (e.g., log transaction details, navigate, etc.)
        // Example: Save transaction ID to Firestore or show a confirmation dialog
      } else {
        // Handle failure or errors from the deep link
        logger.e(
            "Payment failed or invalid response. Status ID: $statusId, Message: $msg");

        // Optionally, show an error message to the user
        Get.snackbar("Payment Failed",
            "Transaction was not successful. Please try again.");
      }
    } else {
      logger.d("Unrecognized deep link received: $uri");
    }
  }
//

// Save a transaction in the `transactions` collection
  Future<void> _saveTransaction({
    required String userId,
    required String transactionId,
    required String billCode,
    required String paymentStatus,
  }) async {
    final transaction = TransactionModel(
      userId: userId,
      transactionId: transactionId,
      billCode: billCode,
      paymentStatus: paymentStatus,
      timestamp: Timestamp.now(),
    );

    await FirebaseFirestore.instance
        .collection('transactions')
        .add(transaction.toJson());

    logger.d("Transaction saved successfully in transactions collection.");
  }

// Update UserModel with the latest transaction details
  Future<void> _updateUserWithTransaction({
    required String transactionId,
    required String billCode,
    required String paymentStatus,
  }) async {
    final userId = controller.user.value.id;
    final userRef = FirebaseFirestore.instance.collection('Users').doc(userId);

    await userRef.update({
      'TransactionId': transactionId,
      'BillCode': billCode,
      'PaymentStatus': paymentStatus,
    });

    logger.d("User model updated with the latest transaction details.");
  }
//

  /// Listen to Firestore document for session changes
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

  /// Update session stage based on Firestore or deep link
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
      default:
        sessionStage.value = SessionStage.outside;
        currentStep.value = 0;
        timerService.stopElapsedTimeTimer();
    }

    logger.i("Session Stage updated to: $sessionStage");
    logger.i("Current Step updated to: $currentStep");
  }

  /// Update session stage to 'paid' in Firestore when deep link is received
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

  /// Restart the parking flow, resetting the session
  void restartFlow() {
    currentStep.value = 0;
    sessionStage.value = SessionStage.outside;
    timerService.stopElapsedTimeTimer();
    logger.i(
        "Flow restarted: Stage reset to ${sessionStage.value}, Step reset to ${currentStep.value}");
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
