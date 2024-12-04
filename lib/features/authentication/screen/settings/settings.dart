import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:swiftpark_new/common/styles/primary_header_container.dart';
import 'package:swiftpark_new/common/widget/appbar/appbar.dart';
import 'package:swiftpark_new/common/widget/list_tile/settings_menu_tile.dart';
import 'package:swiftpark_new/common/widget/loader/loaders.dart';
import 'package:swiftpark_new/common/widget/section_heading/section_heading.dart';
import 'package:swiftpark_new/data/repositories.authentication/authentication/authentication_repositories.dart';
import 'package:swiftpark_new/features/authentication/screen/help_support/help_support_screen.dart';
import 'package:swiftpark_new/features/authentication/screen/profile/profile.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';

import '../../../../common/widget/list_tile/user_profile_tile.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            SwiftPrimaryHeaderContainer(
              child: Column(
                children: [
                  SwiftAppBar(
                    title: Text(
                      'Account',
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium!
                          .apply(color: SwiftColors.white),
                    ),
                  ),
                  const SizedBox(height: SwiftSizes.spaceBtwSections),
                  // User profile
                  SwiftUserProfileTile(
                    onPressed: () => Get.to(() => const ProfileScreen()),
                  ),
                  const SizedBox(
                    height: SwiftSizes.spaceBtwSections,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(SwiftSizes.defaultSpace),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () async {
                        // Show confirmation dialog before logging out
                        final shouldLogout = await Get.defaultDialog<bool>(
                          title: 'Confirm Logout',
                          middleText: 'Are you sure you want to log out?',
                          textConfirm: 'Yes',
                          textCancel: 'No',
                          onConfirm: () {
                            Get.back(result: true); // Return true if confirmed
                          },
                          onCancel: () {
                            Get.back(
                                result: false); // Return false if cancelled
                          },
                        );

                        if (shouldLogout == true) {
                          try {
                            await AuthenticationRepository.instance.logout();
                            // Optionally, you can show a success message after logout
                            SwiftLoaders.successSnackBar(
                                title: 'Success',
                                message:
                                    'You have been logged out successfully.');
                          } catch (e) {
                            // Handle any errors that occurred during logout
                            SwiftLoaders.errorSnackBar(
                              title: 'Logout Failed',
                              message: e.toString(),
                            );
                          }
                        }
                      },
                      child: const Text('Logout'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
