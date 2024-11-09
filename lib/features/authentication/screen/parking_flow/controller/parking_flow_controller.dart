import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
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

  /// Initialize deep link listener
  void _initDeepLinkListener() {
    logger.d("_initDeepLinkListener is running");

    _deepLinkSubscription = uriLinkStream.listen((Uri? uri) async {
      logger.e("Received deep link: $uri");
      if (uri != null && uri.toString() == 'swiftpark://payment-success') {
        await _updateSessionToPaid();
      } else {
        logger.e("Unrecognized deep link received: $uri");
      }
    }, onError: (error) {
      logger.e("Failed to receive deep link: $error");
    });
  }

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
  updateSessionStage(String newStage) {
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
      await updateSessionStage('paid');

      // After updating the session, navigate to the success screen
      Get.offAll(
          () => const PaymentSuccessScreen()); // Navigate to success screen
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
