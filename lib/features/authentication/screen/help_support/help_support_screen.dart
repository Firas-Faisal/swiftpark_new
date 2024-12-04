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
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Message Input Field
              _buildMessageInputField(controller),

              const SizedBox(height: 24),

              // Submit Button
              _buildSubmitButton(controller),
            ],
          ),
        ),
      ),
    );
  }

  // Message Input Field Widget
  Widget _buildMessageInputField(HelpSupportController controller) {
    return TextFormField(
      controller: controller.messageController,
      maxLines: 5,
      decoration: const InputDecoration(
        labelText: 'Message',
        border: OutlineInputBorder(),
      ),
      validator: (value) => SwiftValidator.validateEmptyText('Message', value),
    );
  }

  // Submit Button Widget
  Widget _buildSubmitButton(HelpSupportController controller) {
    return Obx(
      () => SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: SwiftColors.primary,
          ),
          onPressed: controller.isLoading.value
              ? null
              : () {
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
    );
  }
}
