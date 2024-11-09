// lib/features/support/controllers/help_support_controller.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HelpSupportController extends GetxController {
  // Form key for validation
  final formKey = GlobalKey<FormState>();

  // Text editing controllers for form fields
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final messageController = TextEditingController();

  // Loading state
  var isLoading = false.obs;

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
      // Add the support request to Firestore
      await FirebaseFirestore.instance.collection('support_requests').add({
        'name': nameController.text.trim(),
        'email': emailController.text.trim(),
        'message': messageController.text.trim(),
        'timestamp': FieldValue.serverTimestamp(),
      });

      Get.snackbar('Success', 'Support request submitted successfully',
          snackPosition: SnackPosition.BOTTOM);

      // Clear the fields after successful submission
      nameController.clear();
      emailController.clear();
      messageController.clear();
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
    nameController.dispose();
    emailController.dispose();
    messageController.dispose();
    super.onClose();
  }
}
