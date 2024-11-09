import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/common/widget/loader/loaders.dart';
import 'package:swiftpark_new/data/repositories.authentication/user/user_repository.dart';
import 'package:swiftpark_new/features/authentication/popups/full_screen_loader.dart';
import 'package:swiftpark_new/utils/constants/image_strings.dart';
import 'package:swiftpark_new/utils/helpers/network_manager.dart';

import '../../../personalization/controllers/user_controller.dart';
import '../../screen/profile/profile.dart';

//Controller to manage user-related functionality
class UpdateNameController extends GetxController {
  static UpdateNameController get instance => Get.find();

  final firstname = TextEditingController();
  final lastname = TextEditingController();
  final userController = UserController.instance;
  final userRepository = Get.put(UserRepository());
  GlobalKey<FormState> updateUserNameFormKey = GlobalKey<FormState>();

//init user data when Home Screen appears
  @override
  void onInit() {
    initializeNames();
    super.onInit();
  }

  //fetch user record

  Future<void> initializeNames() async {
    firstname.text = userController.user.value.firstname;
    lastname.text = userController.user.value.lastname;
  }

  //update user record
  Future<void> updateUserName() async {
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
      if (!updateUserNameFormKey.currentState!.validate()) {
        SwiftFullScreenLoader.stopLoading();
        return;
      }

      //update user's first name and last name in the Firebase Firestore
      Map<String, dynamic> name = {
        'Firstname': firstname.text.trim(),
        'Lastname': lastname.text.trim()
      };
      await userRepository.updateSingleField(name);

      //update the rx user value
      userController.user.value.firstname = firstname.text.trim();
      userController.user.value.lastname = lastname.text.trim();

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
