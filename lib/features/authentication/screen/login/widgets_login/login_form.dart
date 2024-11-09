import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:swiftpark_new/features/authentication/controller/login/login_controller.dart';
import 'package:swiftpark_new/features/authentication/screen/password_configuration/forget_password.dart';
import 'package:swiftpark_new/features/authentication/screen/signup/signup.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';
import 'package:swiftpark_new/utils/constants/text_strings.dart';
import 'package:swiftpark_new/utils/validators/validation.dart';

class SwiftLoginForm extends StatelessWidget {
  const SwiftLoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Form(
      key: controller.loginFormKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: SwiftSizes.spaceBtwItems),
        child: Column(
          children: [
            //Email
            TextFormField(
              controller: controller.email,
              validator: (value) => SwiftValidator.validateEmail(value),
              decoration: const InputDecoration(
                prefixIcon: Icon(Iconsax.direct_right),
                labelText: SwiftText.email,
              ),
            ),
            const SizedBox(
              height: SwiftSizes.spaceBtwInputFields,
            ),
            //Password
            Obx(
              () => TextFormField(
                expands: false,
                validator: (value) =>
                    SwiftValidator.validateEmptyText('Password', value),
                controller: controller.password,
                obscureText: controller.hidePassword.value,
                decoration: InputDecoration(
                  labelText: SwiftText.password,
                  prefixIcon: const Icon(Iconsax.password_check),
                  suffixIcon: IconButton(
                      onPressed: () => controller.hidePassword.value =
                          !controller.hidePassword.value,
                      icon: Icon(controller.hidePassword.value
                          ? Iconsax.eye_slash
                          : Iconsax.eye)),
                ),
              ),
            ),
            const SizedBox(
              height: SwiftSizes.spaceBtwInputFields,
            ),
            //Remember me and forget password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //Remember Me
                Row(
                  children: [
                    Obx(
                      () => Checkbox(
                          value: !controller.rememberMe.value,
                          onChanged: (value) => controller.rememberMe.value =
                              !controller.rememberMe.value),
                    ),
                    const Text(SwiftText.rememberMe),
                  ],
                ),
                //Forget Password
                TextButton(
                    onPressed: () => Get.to(() => const ForgetPassword()),
                    child: const Text(SwiftText.forgetPassword)),
              ],
            ),
            const SizedBox(height: SwiftSizes.spaceBtwSections),

            //Login Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.emailAndPasswordSignIn(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: SwiftColors.primary,
                  foregroundColor: SwiftColors.black,
                ),
                child: const Text(SwiftText.signin),
              ),
            ),
            const SizedBox(
              height: SwiftSizes.spaceBtwItems,
            ),
            //create account button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Get.to(() => const SignupScreen()),
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: SwiftColors.black,
                ),
                child: const Text(SwiftText.createaccount),
              ),
            ),
            const SizedBox(
              height: SwiftSizes.spaceBtwSections,
            )
          ],
        ),
      ),
    );
  }
}
