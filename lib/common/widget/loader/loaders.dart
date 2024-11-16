import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SwiftLoaders {
  // Hide the current snack bar
  static hideSnackBar() =>
      ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();

  // Custom toast-like snack bar with a message
  static customToast({required String message}) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(
        elevation: 0,
        duration: const Duration(seconds: 3),
        content: Container(
          padding: const EdgeInsets.all(12.0),
          margin: const EdgeInsets.symmetric(horizontal: 30),
          decoration: BoxDecoration(
            color: Colors.grey[800],
            borderRadius: BorderRadius.circular(30),
          ),
          child:
              Text(message, style: Theme.of(Get.context!).textTheme.labelLarge),
        ),
      ),
    );
  }

  // Display a warning snack bar with a title and message
  static warningSnackBar({required String title, String message = ''}) {
    Get.snackbar(
      title,
      message,
      isDismissible: true,
      shouldIconPulse: true,
      backgroundColor: Colors.orange,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(20),
      icon: const Icon(Icons.warning, color: Colors.white),
    );
  }

  // Display an error snack bar with a title and message, with an optional action
  static errorSnackBar({
    required String title,
    String message = '',
    VoidCallback? action, // Optional action for retry
    String actionLabel = 'Retry', // Default action label
  }) {
    Get.snackbar(
      title,
      message,
      isDismissible: true,
      shouldIconPulse: true,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(20),
      icon: const Icon(Icons.error, color: Colors.white),
      mainButton: action != null
          ? TextButton(
              onPressed: action,
              child: Text(actionLabel,
                  style: const TextStyle(color: Colors.white)),
            )
          : null, // If action is provided, show the action button
    );
  }

  // Display a success snack bar with a title and message
  static successSnackBar({
    required String title,
    String message = '',
    int duration = 3,
  }) {
    Get.snackbar(
      title,
      message,
      isDismissible: true,
      shouldIconPulse: true,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: duration),
      margin: const EdgeInsets.all(20),
      icon: const Icon(Icons.check, color: Colors.white),
    );
  }

  // Add customizable options for SnackBar
  static customSnackBar({
    required String title,
    required String message,
    Color backgroundColor = Colors.blue,
    Color textColor = Colors.white,
    IconData icon = Icons.info,
    Duration duration = const Duration(seconds: 3),
    SnackPosition position = SnackPosition.BOTTOM,
    VoidCallback? action, // Optional action
    String actionLabel = 'Retry', // Label for the action button
  }) {
    Get.snackbar(
      title,
      message,
      isDismissible: true,
      shouldIconPulse: true,
      backgroundColor: backgroundColor,
      colorText: textColor,
      snackPosition: position,
      duration: duration,
      margin: const EdgeInsets.all(20),
      icon: Icon(icon, color: textColor),
      mainButton: action != null
          ? TextButton(
              onPressed: action,
              child: Text(actionLabel, style: TextStyle(color: textColor)),
            )
          : null, // If action is provided, show the action button
    );
  }
}
