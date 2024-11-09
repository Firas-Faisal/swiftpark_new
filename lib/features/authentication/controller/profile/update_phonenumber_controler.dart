//Controller to manage user-related functionality
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widget/loader/loaders.dart';
import '../../../../data/repositories.authentication/user/user_repository.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/helpers/network_manager.dart';
import '../../../personalization/controllers/user_controller.dart';
import '../../popups/full_screen_loader.dart';
import '../../screen/profile/profile.dart';

class UpdatePhoneNumberController extends GetxController {
  static UpdatePhoneNumberController get instance => Get.find();

  final phoneNumber = TextEditingController();

  final userController = UserController.instance;
  final userRepository = Get.put(UserRepository());
  GlobalKey<FormState> updatePhoneNumberFormKey = GlobalKey<FormState>();

//init user data when Home Screen appears
  @override
  void onInit() {
    initializePhoneNumber();
    super.onInit();
  }

  //fetch user record

  Future<void> initializePhoneNumber() async {
    phoneNumber.text = userController.user.value.phoneNumber;
  }

  //update user record
  Future<void> updateUserPhoneNumber() async {
    try {
      //start loading
      SwiftFullScreenLoader.openLoadingDialog(
          'We are updating your information...', SwiftImages.docerAnimation);

      //Check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        SwiftFullScreenLoader.stopLoading();
        return;
      }

      //Form validation
      if (!updatePhoneNumberFormKey.currentState!.validate()) {
        SwiftFullScreenLoader.stopLoading();
        return;
      }

      //update user's Phone number in the Firebase Firestore
      Map<String, dynamic> phonenumber = {
        'PhoneNumber': phoneNumber.text.trim(),
      };
      await userRepository.updateSingleField(phonenumber);

      //update the rx user value
      userController.user.value.phoneNumber = phoneNumber.text.trim();

      //remove loader
      SwiftFullScreenLoader.stopLoading();

      //show success message
      SwiftLoaders.successSnackBar(
          title: 'Congratulations!',
          message: 'Your name has been updated successfully');

      //Move to the previous screen
      Get.off(() => const ProfileScreen());
    } catch (e) {
      SwiftFullScreenLoader.stopLoading();
      SwiftLoaders.errorSnackBar(title: 'Error', message: e.toString());
    }
  }
}
