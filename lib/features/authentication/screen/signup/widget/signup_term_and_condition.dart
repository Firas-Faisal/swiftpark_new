import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/features/authentication/controller/signup/signup_controller.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';
import 'package:swiftpark_new/utils/constants/text_strings.dart';

class TermAndCondition extends StatelessWidget {
  const TermAndCondition({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = SignupController.instance;
    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Obx(
            () => Checkbox(
              value: controller.privacyPolicy.value,
              onChanged: (value) => controller.privacyPolicy.value =
                  !controller.privacyPolicy.value,
            ),
          ),
        ),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                  text: '${SwiftText.iAgreeTo} ',
                  style: Theme.of(context).textTheme.bodySmall),
              TextSpan(
                  text: '${SwiftText.privacyPolicy} ',
                  style: Theme.of(context).textTheme.bodyMedium!.apply(
                        color: SwiftColors.black,
                        decoration: TextDecoration.underline,
                        decorationColor: SwiftColors.black,
                      )),
              TextSpan(
                  text: '${SwiftText.and} ',
                  style: Theme.of(context).textTheme.bodySmall),
              TextSpan(
                  text: '${SwiftText.termsOfUse} ',
                  style: Theme.of(context).textTheme.bodyMedium!.apply(
                        color: SwiftColors.black,
                        decoration: TextDecoration.underline,
                        decorationColor: SwiftColors.black,
                      )),
            ],
          ),
        ),
      ],
    );
  }
}
