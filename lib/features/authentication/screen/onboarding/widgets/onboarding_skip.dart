import 'package:flutter/material.dart';
import 'package:swiftpark_new/features/authentication/controller/onboarding/onboarding_controller.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';
import 'package:swiftpark_new/utils/device/device_utility.dart';

class SkipButton extends StatelessWidget {
  const SkipButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: SwiftDeviceUtils.getAppBarHeight(),
      right: SwiftSizes.defaultSpace,
      child: TextButton(
        onPressed: () => OnBoardingController.instance.skipPage(),
        child: const Text("Skip"),
      ),
    );
  }
}
