import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:swiftpark_new/features/authentication/controller/onboarding/onboarding_controller.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';
import 'package:swiftpark_new/utils/device/device_utility.dart';

class OnBoardingDotNavigation extends StatelessWidget {
  const OnBoardingDotNavigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance;
    return Positioned(
      bottom: SwiftDeviceUtils.getBottomNavigationBarHeight() + 25,
      left: SwiftSizes.defaultSpace,
      child: SmoothPageIndicator(
        controller: controller.pageController,
        onDotClicked: controller.dotNavigationClick,
        count: 3,
        effect: const WormEffect(
          dotHeight: 6,
          dotWidth: 12,
          activeDotColor: SwiftColors.primary,
          spacing: 8,
          strokeWidth: 1.5,
        ),
      ),
    );
  }
}
