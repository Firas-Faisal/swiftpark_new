import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:swiftpark_new/common/widget/appbar/appbar.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';
import 'package:swiftpark_new/utils/constants/text_strings.dart';
import 'package:swiftpark_new/utils/validators/validation.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../controller/profile/update_phonenumber_controler.dart';

class ChangePhoneNumber extends StatelessWidget {
  const ChangePhoneNumber({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UpdatePhoneNumberController());
    return Scaffold(
      appBar: SwiftAppBar(
        showBackArrow: true,
        title: Text(
          'Change Phone Number',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(SwiftSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'use real phone number for easy verification, This phone number will appear on your profile and all your Swift Park activities',
              style: Theme.of(context).textTheme.labelMedium,
            ),
            const SizedBox(
              height: SwiftSizes.spaceBtwSections,
            ),

            //Form textfield and button
            Form(
              key: controller.updatePhoneNumberFormKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.phoneNumber,
                    validator: (value) =>
                        SwiftValidator.validatePhoneNumber(value),
                    expands: false,
                    decoration: const InputDecoration(
                      labelText: SwiftText.phoneNumber,
                      prefixIcon: Icon(Iconsax.call),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: SwiftSizes.spaceBtwInputFields,
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.updateUserPhoneNumber(),
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(SwiftColors.primary),
                ),
                child: const Text('Update Phone Number'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
