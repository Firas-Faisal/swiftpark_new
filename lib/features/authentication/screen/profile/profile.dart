import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:flutter/services.dart';
import 'package:swiftpark_new/common/widget/appbar/appbar.dart';
import 'package:swiftpark_new/common/widget/custom_widget/circular_image.dart';
import 'package:swiftpark_new/common/widget/loader/loaders.dart';
import 'package:swiftpark_new/common/widget/section_heading/section_heading.dart';
import 'package:swiftpark_new/features/authentication/screen/home/widget/shimmer_effect.dart';
import 'package:swiftpark_new/features/authentication/screen/profile/widget/change_name.dart';
import 'package:swiftpark_new/features/authentication/screen/profile/widget/change_phonenumber.dart';
import 'package:swiftpark_new/features/authentication/screen/profile/widget/change_username.dart';
import 'package:swiftpark_new/features/authentication/screen/profile/widget/profile_menu.dart';
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';
import 'package:swiftpark_new/utils/constants/image_strings.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return Scaffold(
      appBar: const SwiftAppBar(
        showBackArrow: true,
        title: Text('Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(SwiftSizes.defaultSpace),
        child: Column(
          children: [
            //profile pic
            SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  Obx(() {
                    final networkImage = controller.user.value.profilePicture;
                    final image = networkImage.isNotEmpty
                        ? networkImage
                        : SwiftImages.user;
                    return controller.imageUploading.value
                        ? const SwiftShimmerEffect(
                            height: 80, width: 80, radius: 80)
                        : SwiftCircularImage(
                            image: image,
                            width: 80,
                            height: 80,
                            isNetworkImage: networkImage.isNotEmpty,
                          );
                  }),
                  TextButton(
                      onPressed: () => controller.uploadUserProfilePicture(),
                      child: const Text("Change profile picture"))
                ],
              ),
            ),

            //Details
            const SizedBox(
              height: SwiftSizes.spaceBtwItems / 2,
            ),

            const Divider(),

            const SizedBox(
              height: SwiftSizes.spaceBtwItems,
            ),

            const SwiftSectionHeading(
              title: 'Profile Information',
              showActionButton: false,
            ),

            const SizedBox(
              height: SwiftSizes.spaceBtwItems,
            ),

            SwiftProfileMenu(
              title: 'Name',
              value: controller.user.value.fullName,
              onPressed: () => Get.to(
                () => const ChangeName(),
              ),
            ),
            SwiftProfileMenu(
              title: 'username',
              value: controller.user.value.username,
              onPressed: () => Get.to(
                () => const ChangeUsername(),
              ),
            ),

            const SizedBox(
              height: SwiftSizes.spaceBtwItems / 2,
            ),
            const Divider(),
            const SizedBox(
              height: SwiftSizes.spaceBtwItems,
            ),

            //Personal information
            const SwiftSectionHeading(
              title: 'Personal Information',
              showActionButton: false,
            ),

            const SizedBox(
              height: SwiftSizes.spaceBtwItems,
            ),

            SwiftProfileMenu(
              title: 'User ID',
              value: controller.user.value.id,
              icon: Iconsax.copy,
              onPressed: () {
                Clipboard.setData(ClipboardData(
                    text: controller.user.value.id)); // Copy text to clipboard
                SwiftLoaders.successSnackBar(
                  title: 'Congratulations!',
                  message: 'User ID copied to clipboard',
                ); // Directly call the snackbar
              },
            ),

            SwiftProfileMenu(
              title: 'E-mail',
              value: controller.user.value.email,
              onPressed: () {},
            ),
            SwiftProfileMenu(
              title: 'Phone number',
              value: controller.user.value.phoneNumber,
              onPressed: () => Get.to(
                () => const ChangePhoneNumber(),
              ),
            ),

            const Divider(),

            Center(
              child: TextButton(
                onPressed: () => controller.deleteAccountWarningPopUp(),
                child: const Text(
                  'Close account',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            )
          ],
        ),
        //profile pic
      ),
    );
  }
}
