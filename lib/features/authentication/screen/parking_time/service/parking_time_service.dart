import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';

class ParkingTimerService extends GetxService {
  final elapsedTime = 0.obs;
  final formattedTime = '0 hours 0 minutes'.obs;
  final paymentAmount = 'RM 0.00'.obs;
  final controller = UserController.instance;
  final double ratePerMinute = 0.20; // Set the rate here

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    fetchInitialElapsedTime();
  }

  Future<void> fetchInitialElapsedTime() async {
    try {
      final userId = controller.user.value.id;

      // Check if userId is valid
      if (userId.isEmpty) {
        if (kDebugMode) {
          print("User ID is null or empty. Cannot fetch elapsed time.");
        }
        return; // Exit early if userId is not available
      }

      final DocumentSnapshot userSnapshot = await FirebaseFirestore.instance
          .collection('Users')
          .doc(userId)
          .get();

      final initialElapsedTime = userSnapshot['ElapsedTime'] ?? 0;
      elapsedTime.value = initialElapsedTime;
      formattedTime.value = formatDuration(elapsedTime.value);
      paymentAmount.value = calculatePayment(elapsedTime.value);
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching initial elapsed time: $e");
      }
    }
  }

  void startElapsedTimeTimer() {
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      elapsedTime.value += 60; // Increment by 60 seconds every minute
      formattedTime.value = formatDuration(elapsedTime.value);
      paymentAmount.value = calculatePayment(elapsedTime.value);

      // Update Firestore every minute
      updateElapsedTimeInFirebase();
    });
  }

  void stopElapsedTimeTimer() {
    _timer?.cancel();
  }

  Future<void> resetElapsedTime() async {
    elapsedTime.value = 0;
    formattedTime.value = '0 hours 0 minutes';
    paymentAmount.value = 'RM 0.00';

    try {
      final userId = controller.user.value.id;

      if (userId.isEmpty) {
        if (kDebugMode) {
          print("User ID is null or empty. Cannot reset elapsed time.");
        }
        return;
      }

      await FirebaseFirestore.instance.collection('Users').doc(userId).update({
        'ElapsedTime': elapsedTime.value,
      });
    } catch (e) {
      if (kDebugMode) {
        print("Error resetting elapsed time in Firebase: $e");
      }
    }
  }

  double calculateCurrentPayment() {
    double cost = (elapsedTime.value / 60) * ratePerMinute;
    return double.parse(cost.toStringAsFixed(2));
  }

  Future<void> updateElapsedTimeInFirebase() async {
    try {
      final userId = controller.user.value.id;

      if (userId.isEmpty) {
        if (kDebugMode) {
          print("User ID is null or empty. Cannot update elapsed time.");
        }
        return;
      }

      await FirebaseFirestore.instance.collection('Users').doc(userId).update({
        'ElapsedTime': elapsedTime.value,
        'LastSessionUpdate': Timestamp.now(),
      });
    } catch (e) {
      if (kDebugMode) {
        print("Error updating elapsed time in Firebase: $e");
      }
    }
  }

  String formatDuration(int seconds) {
    final hours = (seconds ~/ 3600).toString();
    final minutes = ((seconds % 3600) ~/ 60).toString();
    return "$hours hours $minutes minutes";
  }

  String calculatePayment(int seconds) {
    double cost = (seconds / 60) * ratePerMinute;
    return 'RM ${cost.toStringAsFixed(2)}';
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
