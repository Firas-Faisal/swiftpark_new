// lib/features/support/controllers/help_support_controller.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';

class HelpSupportController extends GetxController {
  // Form key for validation
  final formKey = GlobalKey<FormState>();

  // Text editing controllers for form fields

  final messageController = TextEditingController();
  final controller =
      UserController.instance; // Get the instance of UserController

  // Loading state
  var isLoading = true.obs;

  // Function to submit form data to Firestore
  Future<void> submitSupportRequest() async {
    // Trigger validation using the formKey
    if (!formKey.currentState!.validate()) {
      // If the form is not valid, show a snackbar or return
      Get.snackbar('Error', 'Please fix the errors in the form.',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isLoading.value = true;

    try {
      await FirebaseFirestore.instance.collection('support_requests').add({
        'name': controller.user.value.fullName,
        'email': controller.user.value.email,
        'message': messageController.text.trim(),
        'timestamp': FieldValue.serverTimestamp(),
      });

      Get.snackbar('Success', 'Support request submitted successfully',
          snackPosition: SnackPosition.BOTTOM);

      // Clear the fields after successful submission

      messageController.clear();
      FocusScope.of(Get.context!).unfocus();
    } catch (e) {
      Get.snackbar('Error', 'Failed to submit: $e',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    // Dispose controllers when no longer needed

    messageController.dispose();
    super.onClose();
  }
}
