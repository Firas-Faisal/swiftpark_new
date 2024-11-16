import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:swiftpark_new/common/widget/loader/loaders.dart';
import 'package:swiftpark_new/data/repositories.authentication/authentication/authentication_repositories.dart';
import 'package:swiftpark_new/features/authentication/popups/full_screen_loader.dart';
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';
import 'package:swiftpark_new/utils/constants/image_strings.dart';
import 'package:swiftpark_new/utils/helpers/network_manager.dart';

class LoginController extends GetxController {
  // Variables
  final rememberMe = false.obs;
  final hidePassword = true.obs;
  final localStorage = GetStorage();
  final email = TextEditingController();
  final password = TextEditingController();
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final userController = UserController.instance;

  // Track login state
  final isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Check if Remember me is selected
    email.text = localStorage.read('REMEMBER_ME_EMAIL') ?? '';
    // password.text = localStorage.read('REMEMBER_ME_PASSWORD');
    rememberMe.value = true;

    // Check the current login status
    checkLoginStatus();
  }

  // Check if user is logged in
  void checkLoginStatus() {
    if (AuthenticationRepository.instance.authUser != null) {
      isLoggedIn.value = true; // User is logged in
      // Navigate to home or appropriate screen
      AuthenticationRepository.instance.screenRedirect();
    } else {
      isLoggedIn.value = false; // User is not logged in
    }
  }

  // Email and Password login
  Future<void> emailAndPasswordSignIn() async {
    if (AuthenticationRepository.instance.authUser != null) {
      SwiftLoaders.warningSnackBar(
          title: 'Already Logged In', message: 'You are already logged in.');
      return;
    }

    if (!loginFormKey.currentState!.validate()) {
      SwiftLoaders.errorSnackBar(
          title: 'Invalid Input',
          message: 'Please correct the errors in the form.');
      return;
    }

    try {
      SwiftFullScreenLoader.openLoadingDialog(
          'Logging you in...', SwiftImages.docerAnimation);

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        SwiftLoaders.errorSnackBar(
            title: 'No Internet',
            message: 'Please check your internet connection.');
        return;
      }

      if (rememberMe.value) {
        localStorage.write('REMEMBER_ME_EMAIL', email.text.trim());
      }

      final userCredential = await AuthenticationRepository.instance
          .logInWithEmailAndPassword(email.text.trim(), password.text.trim());
      // Run these operations in parallel
      await Future.wait([
        userController.saveUserRecord(userCredential),
        userController.fetchUserRecord(),
      ]);

      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      if (e is FirebaseAuthException) {
        SwiftLoaders.errorSnackBar(
          title: 'Authentication Error',
          message: e.message ?? 'An unknown error occurred',
        );
      } else {
        SwiftLoaders.errorSnackBar(
          title: 'Login Failed',
          message: e.toString(),
        );
      }
    } finally {
      SwiftFullScreenLoader.stopLoading();
    }
  }

  // Future<void> emailAndPasswordSignIn() async {
  //   try {
  //     // Start Loader
  //     SwiftFullScreenLoader.openLoadingDialog(
  //         'Logging you in...', SwiftImages.docerAnimation);

  //     // Check internet connection
  //     final isConnected = await NetworkManager.instance.isConnected();
  //     if (!isConnected) {
  //       SwiftFullScreenLoader.stopLoading();
  //       return;
  //     }

  //     // Validate form
  //     if (!loginFormKey.currentState!.validate()) {
  //       SwiftFullScreenLoader.stopLoading();
  //       return;
  //     }

  //     // Save Data if Remember me selected
  //     if (rememberMe.value) {
  //       localStorage.write('REMEMBER_ME_EMAIL', email.text.trim());
  //       localStorage.write('REMEMBER_ME_PASSWORD', password.text.trim());
  //     }

  //     // Login user in the Firebase Authentication
  //     final userCredential = await AuthenticationRepository.instance
  //         .logInWithEmailAndPassword(email.text.trim(), password.text.trim());

  //     // Stop Loader
  //     SwiftFullScreenLoader.stopLoading();

  //     // Redirect to appropriate screen
  //     AuthenticationRepository.instance.screenRedirect();
  //   } catch (e) {
  //     SwiftFullScreenLoader.stopLoading();
  //     SwiftLoaders.errorSnackBar(title: 'Oh snap!', message: e.toString());
  //   }
  // }

  // Google Sign in
  Future<void> googleSignIn() async {
    try {
      SwiftFullScreenLoader.openLoadingDialog(
          'Logging you in...', SwiftImages.docerAnimation);

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        SwiftFullScreenLoader.stopLoading();
        return;
      }

      // Login user in Firebase Authentication
      final userCredentials =
          await AuthenticationRepository.instance.signInWithGoogle();

      // Save user record and wait for it to complete
      await userController.saveUserRecord(userCredentials);

      // Important: Wait for the user data to be properly fetched
      await userController.fetchUserRecord();

      SwiftFullScreenLoader.stopLoading();

      // Only redirect after we're sure we have the user data
      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      SwiftFullScreenLoader.stopLoading();
      SwiftLoaders.errorSnackBar(
        title: 'Oh snap!',
        message: e.toString(),
      );
    }
  }

  // Method to log out the user
  Future<void> logout() async {
    try {
      await AuthenticationRepository.instance
          .logout(); // Call logout from repository
      // Any additional cleanup can be done here if necessary
    } catch (e) {
      // Handle logout errors, show a snack bar or dialog
      SwiftLoaders.errorSnackBar(title: 'Logout Failed', message: e.toString());
    }
  }
}
