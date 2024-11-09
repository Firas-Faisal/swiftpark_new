import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:swiftpark_new/features/authentication/controller/signup/signup_controller.dart';
import 'package:swiftpark_new/features/authentication/screen/signup/widget/signup_term_and_condition.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';
import 'package:swiftpark_new/utils/constants/text_strings.dart';
import 'package:swiftpark_new/utils/validators/validation.dart';

// This widget builds the sign-up form for user registration.
class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    // Create an instance of the SignupController using GetX for state management.
    final controller = Get.put(SignupController());

    return Form(
      key: controller.signupFormKey, // Attach the form key from the controller.
      child: Column(
        children: [
          // Row for First and Last Name fields side-by-side
          Row(
            children: [
              // First Name field
              Expanded(
                child: TextFormField(
                  expands: false,
                  controller: controller.firstname,
                  validator: (value) =>
                      SwiftValidator.validateEmptyText('First name', value),
                  decoration: const InputDecoration(
                    labelText: SwiftText.firstName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
              const SizedBox(width: SwiftSizes.spaceBtwItems),
              // Last Name field
              Expanded(
                child: TextFormField(
                  validator: (value) =>
                      SwiftValidator.validateEmptyText('Last name', value),
                  controller: controller.lastname,
                  expands: false,
                  decoration: const InputDecoration(
                    labelText: SwiftText.secondName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: SwiftSizes.spaceBtwInputFields),

          // Username Field
          TextFormField(
            validator: (value) =>
                SwiftValidator.validateEmptyText('Username', value),
            expands: false,
            controller: controller.username,
            decoration: const InputDecoration(
              labelText: SwiftText.username,
              prefixIcon: Icon(Iconsax.user_edit),
            ),
          ),
          const SizedBox(height: SwiftSizes.spaceBtwInputFields),

          // Email Field
          TextFormField(
            validator: (value) => SwiftValidator.validateEmail(value),
            controller: controller.email,
            expands: false,
            decoration: const InputDecoration(
              labelText: SwiftText.email,
              prefixIcon: Icon(Iconsax.direct_right),
            ),
          ),
          const SizedBox(height: SwiftSizes.spaceBtwInputFields),

          // Phone Number Field
          TextFormField(
            validator: (value) => SwiftValidator.validatePhoneNumber(value),
            expands: false,
            controller: controller.phoneNumber,
            decoration: const InputDecoration(
              labelText: SwiftText.phoneNumber,
              prefixIcon: Icon(Iconsax.call),
            ),
          ),
          const SizedBox(height: SwiftSizes.spaceBtwInputFields),

          // Plate Number Field
          TextFormField(
            validator: (value) =>
                SwiftValidator.validateEmptyText('Plate number', value),
            expands: false,
            controller: controller.plateNumber,
            decoration: const InputDecoration(
              labelText: SwiftText.plateNumber,
              prefixIcon: Icon(Iconsax.car),
            ),
          ),
          const SizedBox(height: SwiftSizes.spaceBtwInputFields),

          // Password Field with Obscure Text Toggle
          Obx(
            () => TextFormField(
              expands: false,
              validator: (value) => SwiftValidator.validatePassword(value),
              controller: controller.password,
              obscureText: controller.hidePassword.value, // Toggles visibility.
              decoration: InputDecoration(
                labelText: SwiftText.password,
                prefixIcon: const Icon(Iconsax.password_check),
                suffixIcon: IconButton(
                  onPressed: () => controller.hidePassword.value = !controller
                      .hidePassword.value, // Toggle password visibility.
                  icon: Icon(controller.hidePassword.value
                      ? Iconsax.eye_slash
                      : Iconsax.eye),
                ),
              ),
            ),
          ),
          const SizedBox(height: SwiftSizes.spaceBtwInputFields),

          // Terms and Conditions checkbox
          const TermAndCondition(),
          const SizedBox(height: SwiftSizes.spaceBtwSections),

          // Sign-Up Button
          SizedBox(
            width: double.infinity, // Full width button.
            child: ElevatedButton(
              onPressed: () => controller.signup(), // Calls signup function.
              style: ElevatedButton.styleFrom(
                backgroundColor: SwiftColors.primary, // Custom button color.
              ),
              child: const Text(SwiftText.createaccount),
            ),
          ),
        ],
      ),
    );
  }
}
