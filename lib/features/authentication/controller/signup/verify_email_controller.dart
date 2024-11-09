import 'dart:async';

import 'package:get/get.dart';
import 'package:swiftpark_new/common/widget/loader/loaders.dart';
import 'package:swiftpark_new/common/widget/widget_login_signup/success_screen/success_screen.dart';
import 'package:swiftpark_new/data/repositories.authentication/authentication/authentication_repositories.dart';
import 'package:swiftpark_new/data/services/firebase_auth_services.dart';
import 'package:swiftpark_new/utils/constants/image_strings.dart';
import 'package:swiftpark_new/utils/constants/text_strings.dart';
// Adjust the import path accordingly


class VerifyEmailController extends GetxController {
  final FirebaseAuthService authService = Get.put(FirebaseAuthService());

  @override
  void onInit() {
    sendEmailVerification();
    setTimerForAutoRedirect();
    super.onInit();
  }

  Future<void> sendEmailVerification() async {
    try {
      await authService.sendEmailVerification();
      SwiftLoaders.successSnackBar(
          title: 'Email Sent',
          message: 'Email verification link sent to your email');
    } catch (e) {
      SwiftLoaders.errorSnackBar(title: 'Error', message: e.toString());
    }
  }

  void setTimerForAutoRedirect() {
    Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (await authService.isEmailVerified()) {
        timer.cancel();
        Get.off(() => SuccessScreen(
              image: SwiftImages.checkRegister,
              title: SwiftText.accountCreated,
              subTitle: SwiftText.accountSuccesfullyCreatedSubtitle,
              onPressed: () =>
                  AuthenticationRepository.instance.screenRedirect(),
            ));
      }
    });

    // Optional: Add a timeout for the verification process
    Future.delayed(const Duration(minutes: 2), () {
      SwiftLoaders.errorSnackBar(
        title: 'Verification Timeout',
        message:
            'Email verification is taking longer than expected. Please try again.',
      );
    });
  }

  Future<void> checkEmailVerificationStatus() async {
    if (await authService.isEmailVerified()) {
      Get.off(() => SuccessScreen(
            image: SwiftImages.checkRegister,
            title: SwiftText.accountCreated,
            subTitle: SwiftText.accountSuccesfullyCreatedSubtitle,
            onPressed: () => AuthenticationRepository.instance.screenRedirect(),
          ));
    }
  }
}
