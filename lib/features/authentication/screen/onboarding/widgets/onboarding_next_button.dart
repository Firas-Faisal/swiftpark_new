import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:swiftpark_new/features/authentication/controller/onboarding/onboarding_controller.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';
import 'package:swiftpark_new/utils/device/device_utility.dart';

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: SwiftSizes.defaultSpace,
      bottom: SwiftDeviceUtils.getBottomNavigationBarHeight(),
      child: ElevatedButton(
        onPressed: () => OnBoardingController.instance.nextPage(),
        style: ElevatedButton.styleFrom(
          shape: const CircleBorder(),
          foregroundColor: SwiftColors.blue,
          backgroundColor: SwiftColors.transparent,
          side: const BorderSide(
            color: SwiftColors.transparent,
          ),
        ),
        child: const Icon(Iconsax.arrow_right_2, size: 45),
      ),
    );
  }
}
