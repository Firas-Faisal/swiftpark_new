import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/common/widget/loader/loaders.dart';
import 'package:swiftpark_new/data/repositories.authentication/authentication/authentication_repositories.dart';
import 'package:swiftpark_new/data/repositories.authentication/user/user_repository.dart';
import 'package:swiftpark_new/features/authentication/popups/full_screen_loader.dart';
import 'package:swiftpark_new/features/authentication/screen/signup/verify_email.dart';
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';
import 'package:swiftpark_new/features/personalization/models/user_model.dart';
import 'package:swiftpark_new/utils/constants/image_strings.dart';
import 'package:swiftpark_new/utils/helpers/network_manager.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  //variable
  final hidePassword = true.obs;
  final privacyPolicy = true.obs;
  final email = TextEditingController();
  final lastname = TextEditingController();
  final firstname = TextEditingController();
  final password = TextEditingController();
  final phoneNumber = TextEditingController();
  final username = TextEditingController();
  final plateNumber = TextEditingController();
  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();

  //signup

  void signup() async {
    try {
      // Privacy Policy check
      if (!privacyPolicy.value) {
        //Show error message
        SwiftLoaders.warningSnackBar(
            title: 'Oh snap!',
            message: 'Please accept the terms and conditions');
        return;
      }

      //Start Loader
      SwiftFullScreenLoader.openLoadingDialog(
          'We are processing your information', SwiftImages.docerAnimation);

      //Check internet connection
      final isConnected = await NetworkManager.instance.isConnected();

      if (!isConnected) {
        SwiftFullScreenLoader.stopLoading();
        return;
      }

      //Validate form
      if (!signupFormKey.currentState!.validate()) {
        SwiftFullScreenLoader.stopLoading();
        return;
      }

      // Register user in the Firebase Authentification & save user data in Firebase
      final userCredential = await AuthenticationRepository.instance
          .registerWithEmailAndPassword(
              email.text.trim(), password.text.trim());

      // Save Authenticated user data in Firestore
      final newUser = UserModel(
        id: userCredential.user!.uid,
        firstname: firstname.text.trim(),
        lastname: lastname.text.trim(),
        email: email.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        username: username.text.trim(),
        plateNumber: plateNumber.text.trim(),
        profilePicture: '',
      );

      final userRepository = Get.put(UserRepository());
      await userRepository.saveUserRecord(newUser);
      final userController = Get.find<UserController>();
      await userController.fetchUserRecord();
      //Remove Loader
      SwiftFullScreenLoader.stopLoading();

      //Show success message
      SwiftLoaders.successSnackBar(
          title: 'Congratulations',
          message: 'Account created successfully,verify email to continue');

      //Move to Verify Email Screen
      Get.to(() => VerifyEmailScreen(email: email.text.trim()));
    } catch (e) {
      //Remove Loader
      SwiftFullScreenLoader.stopLoading();
      //Show some generic error to the useer
      SwiftLoaders.errorSnackBar(title: 'Oh snap!', message: e.toString());
    }
  }
}
