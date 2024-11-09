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
