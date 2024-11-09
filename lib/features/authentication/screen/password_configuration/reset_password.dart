import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/features/authentication/controller/forget_password/forget_password_controller.dart';
import 'package:swiftpark_new/features/authentication/screen/login/login.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';
import 'package:swiftpark_new/utils/constants/image_strings.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';
import 'package:swiftpark_new/utils/constants/text_strings.dart';
import 'package:swiftpark_new/utils/helpers/helper_functions.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.clear),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              //image
              Image(
                image: const AssetImage(SwiftImages.deliveredEmail),
                width: SwiftHelperFunctions.screenWidth() * 0.6,
              ),
              const SizedBox(
                height: SwiftSizes.spaceBtwSections,
              ),
              //title and subtitle
              Text(
                SwiftText.changeYourPasswordTitle,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(
                height: SwiftSizes.spaceBtwItems,
              ),

              Text(
                SwiftText.changeYourPasswordsubTitle,
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(
                height: SwiftSizes.spaceBtwSections,
              ),

              //button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                    onPressed: () => Get.offAll(() => const LoginScreen()),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SwiftColors.primary,
                    ),
                    child: const Text(SwiftText.done)),
              ),
              const SizedBox(height: SwiftSizes.spaceBtwItems),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                    onPressed: () => ForgetPasswordController.instance
                        .resendPasswordResetEmail(email),
                    child: const Text(SwiftText.resendEmail)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
