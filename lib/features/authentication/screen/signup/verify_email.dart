import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/data/repositories.authentication/authentication/authentication_repositories.dart';
import 'package:swiftpark_new/features/authentication/controller/signup/verify_email_controller.dart';
import 'package:swiftpark_new/utils/constants/image_strings.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';
import 'package:swiftpark_new/utils/constants/text_strings.dart';
import 'package:swiftpark_new/utils/helpers/helper_functions.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({
    super.key,
    this.email,
  });

  final String? email;
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VerifyEmailController());

    return Scaffold(
      /// The close icon in the appbar is used to log out the user and redirect hem to the login screen.
      /// This approach  is taken to handle scenarioos where the user enters the regstration process
      /// and the data is stored, Upon reopening the app, it checked if the email is verified
      /// If not verified , the app always navigate to the verification process

      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => AuthenticationRepository.instance.logout(),
            icon: const Icon(CupertinoIcons.clear),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(SwiftSizes.defaultSpace),
          child: Column(
            children: [
              //image
              Image(
                image: const AssetImage(SwiftImages.verifyEmail),
                width: SwiftHelperFunctions.screenWidth() * 0.6,
              ),
              const SizedBox(
                height: SwiftSizes.spaceBtwSections,
              ),
              //title and subtitle
              Text(
                SwiftText.confirmEmail,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(
                height: SwiftSizes.spaceBtwItems,
              ),
              Text(
                email ?? '',
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(
                height: SwiftSizes.spaceBtwSections,
              ),
              Text(
                SwiftText.confirmEmailSubtitle,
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
                  onPressed: () => controller.checkEmailVerificationStatus(),
                  child: const Text(SwiftText.buttonContinue),
                ),
              ),
              const SizedBox(
                height: SwiftSizes.spaceBtwItems,
              ),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => controller.sendEmailVerification(),
                  child: const Text(SwiftText.resendEmail),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
