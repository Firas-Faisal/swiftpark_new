import 'dart:async';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/common/widget/loader/loaders.dart';
import 'package:swiftpark_new/common/widget/widget_login_signup/success_screen/success_screen.dart';
import 'package:swiftpark_new/data/repositories.authentication/authentication/authentication_repositories.dart';
import 'package:swiftpark_new/data/services/firebase_auth_services.dart';
import 'package:swiftpark_new/utils/constants/image_strings.dart';
import 'package:swiftpark_new/utils/constants/text_strings.dart';

class VerifyEmailController extends GetxController {
  final FirebaseAuthService authService = Get.put(FirebaseAuthService());
  Timer? verificationTimer;
  bool isTimeout = false;

  @override
  void onInit() {
    super.onInit();
    sendEmailVerification();
    setTimerForAutoRedirect();
  }

  // Send email verification
  Future<void> sendEmailVerification() async {
    try {
      await authService.sendEmailVerification();
      SwiftLoaders.successSnackBar(
        title: 'Email Sent',
        message: 'Email verification link sent to your email',
      );
    } catch (e) {
      SwiftLoaders.errorSnackBar(
        title: 'Error',
        message: e.toString(),
      );
    }
  }

  // Set timer for auto redirect when email is verified
  // void setTimerForAutoRedirect() {
  //   isTimeout = false;

  //   verificationTimer =
  //       Timer.periodic(const Duration(seconds: 5), (timer) async {
  //     if (await authService.isEmailVerified()) {
  //       timer.cancel();
  //       Get.off(() => SuccessScreen(
  //             image: SwiftImages.checkRegister,
  //             title: SwiftText.accountCreated,
  //             subTitle: SwiftText.accountSuccesfullyCreatedSubtitle,
  //             onPressed: () =>
  //                 AuthenticationRepository.instance.screenRedirect(),
  //           ));
  //     }
  //   });

  //   // Timeout after 2 minutes and show retry option
  //   Future.delayed(const Duration(minutes: 2), () {
  //     if (!isTimeout) {
  //       isTimeout = true;
  //       verificationTimer?.cancel();
  //       SwiftLoaders.errorSnackBar(
  //         title: 'Verification Timeout',
  //         message:
  //             'Email verification is taking longer than expected. Please try again.',
  //       );
  //       // Provide option to retry sending verification email
  //       // showRetryVerificationOption();
  //     }
  //   });
  // }
// Set timer for auto redirect when email is verified
void setTimerForAutoRedirect() {
  isTimeout = false;
  checkEmailVerificationStatusPeriodically();

  // Timeout after 2 minutes and show retry option
  Future.delayed(const Duration(minutes: 2), () {
    if (!isTimeout) {
      isTimeout = true;
      SwiftLoaders.errorSnackBar(
        title: 'Verification Timeout',
        message:
            'Email verification is taking longer than expected. Please try again.',
      );
    }
  });
}
Future<void> checkEmailVerificationStatusPeriodically() async {
  int attempts = 0;
  const int maxAttempts = 5;

  while (attempts < maxAttempts && !isTimeout) {
    try {
      await Future.delayed(const Duration(seconds: 5));

      if (await authService.isEmailVerified()) {
        // Successfully verified email
        isTimeout = true;  // Stop further checks
        Get.off(() => SuccessScreen(
              image: SwiftImages.checkRegister,
              title: SwiftText.accountCreated,
              subTitle: SwiftText.accountSuccesfullyCreatedSubtitle,
              onPressed: () =>
                  AuthenticationRepository.instance.screenRedirect(),
            ));
        break;
      }
    } catch (e) {
      // Handle any network or service errors here
      FirebaseCrashlytics.instance.recordError(e, null);
      FirebaseCrashlytics.instance.recordError(e, null);
      attempts++;
      if (attempts >= maxAttempts) {
        SwiftLoaders.errorSnackBar(
          title: 'Verification Error',
          message: 'Failed to verify email after several attempts.',
        );
        break;
      }
    }
  }
}


  // Check email verification status manually (can be called on user action)
  Future<void> checkEmailVerificationStatus() async {
    if (await authService.isEmailVerified()) {
      Get.off(() => SuccessScreen(
            image: SwiftImages.checkRegister,
            title: SwiftText.accountCreated,
            subTitle: SwiftText.accountSuccesfullyCreatedSubtitle,
            onPressed: () => AuthenticationRepository.instance.screenRedirect(),
          ));
    } else {
      SwiftLoaders.errorSnackBar(
        title: 'Email not verified',
        message: 'Your email is not yet verified.',
      );
    }
  }

  // // Show retry option after timeout
  // void showRetryVerificationOption() {
  //   SwiftLoaders.errorSnackBar(
  //     title: 'Verification Timeout',
  //     message: 'It seems the verification email has not arrived. Would you like to resend it?',
  //     action: () async {
  //       await sendEmailVerification();
  //       setTimerForAutoRedirect(); // Restart the verification process
  //     },
  //   );
  // }

  @override
  void onClose() {
    verificationTimer?.cancel();
    super.onClose();
  }
}
