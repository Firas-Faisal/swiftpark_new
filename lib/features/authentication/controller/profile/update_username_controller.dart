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

class UpdateUsernameController extends GetxController {
  static UpdateUsernameController get instance => Get.find();

  final username = TextEditingController();

  final userController = UserController.instance;
  final userRepository = Get.put(UserRepository());
  GlobalKey<FormState> updateUserUsernameFormKey = GlobalKey<FormState>();

//init user data when Home Screen appears
  @override
  void onInit() {
    initializeUsername();
    super.onInit();
  }

  //fetch user record

  Future<void> initializeUsername() async {
    username.text = userController.user.value.username;
  }

  //update user record
  Future<void> updateUserUsername() async {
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
      if (!updateUserUsernameFormKey.currentState!.validate()) {
        SwiftFullScreenLoader.stopLoading();
        return;
      }

      //update user's username in the Firebase Firestore
      Map<String, dynamic> userName = {
        'Username': username.text.trim(),
      };
      await userRepository.updateSingleField(userName);

      //update the rx user value
      userController.user.value.username = username.text.trim();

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
