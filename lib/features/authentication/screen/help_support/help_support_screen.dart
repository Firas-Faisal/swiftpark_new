// lib/features/support/screens/help_support_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/common/widget/appbar/appbar.dart';
import 'package:swiftpark_new/features/authentication/controller/help_support/controller_help_suport.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';
import 'package:swiftpark_new/utils/validators/validation.dart';


class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HelpSupportController controller = Get.put(HelpSupportController());

    return Scaffold(
      appBar: const SwiftAppBar(
        showBackArrow: true,
        title: Text('Help & Support'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: controller.formKey, // Use form key for validation.
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Get Help or Contact Support',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // Name Field with Validation
              TextFormField(
                controller: controller.nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    SwiftValidator.validateEmptyText('Name', value),
              ),
              const SizedBox(height: 16),

              // Email Field with Validation
              TextFormField(
                controller: controller.emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => SwiftValidator.validateEmail(value),
              ),
              const SizedBox(height: 16),

              // Message Field with Validation
              TextFormField(
                controller: controller.messageController,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: 'Message',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    SwiftValidator.validateEmptyText('Message', value),
              ),
              const SizedBox(height: 24),

              // Submit Button with Loading Indicator
              Obx(
                () => SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SwiftColors.primary,
                    ),
                    onPressed: controller.isLoading.value
                        ? null
                        : () {
                            // Trigger form validation
                            if (controller.formKey.currentState!.validate()) {
                              controller.submitSupportRequest();
                            }
                          },
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(
                            color: Colors.white,
                          )
                        : const Text('Submit'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
