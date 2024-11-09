import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/features/authentication/controller/login/login_controller.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';
import 'package:swiftpark_new/utils/constants/image_strings.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';


class SwiftSocialButton extends StatelessWidget {
  const SwiftSocialButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: SwiftColors.grey),
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            onPressed: () => controller.googleSignIn(),
            icon: const Image(
              width: SwiftSizes.iconMd,
              height: SwiftSizes.iconMd,
              image: AssetImage(SwiftImages.google),
            ),
          ),
        ),
        const SizedBox(
          width: SwiftSizes.spaceBtwItems,
        ),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: SwiftColors.grey),
            borderRadius: BorderRadius.circular(100),
          ),
        ),
      ],
    );
  }
}
