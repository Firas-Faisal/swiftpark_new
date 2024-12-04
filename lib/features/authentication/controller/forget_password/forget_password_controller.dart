import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/common/widget/loader/loaders.dart';
import 'package:swiftpark_new/data/repositories.authentication/authentication/authentication_repositories.dart';
import 'package:swiftpark_new/features/authentication/popups/full_screen_loader.dart';
import 'package:swiftpark_new/features/authentication/screen/password_configuration/reset_password.dart';
import 'package:swiftpark_new/utils/constants/image_strings.dart';
import 'package:swiftpark_new/utils/helpers/network_manager.dart';

class ForgetPasswordController extends GetxController {
  static ForgetPasswordController get instance => Get.find();

  //variable
  final email = TextEditingController();
  GlobalKey<FormState> forgetPasswordFormKey = GlobalKey<FormState>();

  //send reset password email
  sendPasswordResetEmail() async {
    try {
      SwiftFullScreenLoader.openLoadingDialog(
          'Sending password reset email...', SwiftImages.docerAnimation);

      final emailExists = await checkIfEmailExists(email.text.trim());

      if (!emailExists) {
        SwiftLoaders.errorSnackBar(
            title: 'Email Not Found',
            message: 'No account exists with this email address');
        SwiftFullScreenLoader.stopLoading();

        return;
      }

      //Check internet connection
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        SwiftFullScreenLoader.stopLoading();
        return;
      }

      //Form validation
      if (!forgetPasswordFormKey.currentState!.validate()) {
        SwiftFullScreenLoader.stopLoading();
        return;
      }

      //send Email and Password
      await AuthenticationRepository.instance
          .sendPasswordResetEmail(email.text.trim());

      //Remove loader
      SwiftFullScreenLoader.stopLoading();

      //Show success Screen
      SwiftLoaders.successSnackBar(
          title: 'Email Sent',
          message: 'Please check your email to reset your password'.tr);

      //Redirect
      Get.to(() => ResetPasswordScreen(email: email.text.trim()));
    } catch (e) {
      SwiftFullScreenLoader.stopLoading();
      SwiftLoaders.errorSnackBar(title: 'Error', message: e.toString());
    }
  }

  Future<bool> checkIfEmailExists(String email) async {
    try {
      // Check for empty or invalid email

      // Query Firestore collection for users to check if email exists
      final querySnapshot = await FirebaseFirestore.instance
          .collection('Users') // Replace with your actual users collection name
          .where('Email', isEqualTo: email.toLowerCase().trim())
          .limit(1)
          .get();
      if (email.isEmpty) {
        SwiftLoaders.errorSnackBar(
            title: 'Invalid Email', message: 'Please enter a valid email');
        return false;
      }
      // Return true if any documents are found, false otherwise
      return querySnapshot.docs.isNotEmpty;
    } catch (e) {
      // Log the error
      if (kDebugMode) {
        print('Error checking email existence: $e');
      }

      // Optionally show a specific error loader
      SwiftLoaders.errorSnackBar(
          title: 'Check Failed',
          message: 'Unable to verify email. Please try again.');

      return false;
    }
  }

  resendPasswordResetEmail(String email) async {
    try {
      SwiftFullScreenLoader.openLoadingDialog(
          'Sending password reset email...', SwiftImages.docerAnimation);

      //Check internet connection
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        SwiftFullScreenLoader.stopLoading();
        return;
      }

      //send Email and Password
      await AuthenticationRepository.instance.sendPasswordResetEmail(email);

      //Remove loader
      SwiftFullScreenLoader.stopLoading();

      //Show success Screen
      SwiftLoaders.successSnackBar(
          title: 'Email Sent',
          message: 'Please check your email to reset your password'.tr);
    } catch (e) {
      SwiftFullScreenLoader.stopLoading();
      SwiftLoaders.errorSnackBar(title: 'Error', message: e.toString());
    }
  }
}
