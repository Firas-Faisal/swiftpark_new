import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/features/authentication/controller/onboarding/onboarding_controller.dart';
import 'package:swiftpark_new/features/authentication/screen/onboarding/widgets/onboarding_indicator.dart';
import 'package:swiftpark_new/features/authentication/screen/onboarding/widgets/onboarding_next_button.dart';
import 'package:swiftpark_new/features/authentication/screen/onboarding/widgets/onboarding_page.dart';
import 'package:swiftpark_new/features/authentication/screen/onboarding/widgets/onboarding_skip.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';
import 'package:swiftpark_new/utils/constants/image_strings.dart';
import 'package:swiftpark_new/utils/constants/text_strings.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());

    return Scaffold(
      backgroundColor: SwiftColors.primaryBackground,
      body: Stack(
        children: [
          //Horizontal Scrollable Page
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: const [
              OnBoardingPage(
                image: SwiftImages.onBoard1,
                title: SwiftText.onBoardingTitle1,
                subtitle: SwiftText.onBoardingSubtitle1,
              ),
              OnBoardingPage(
                image: SwiftImages.onBoard2,
                title: SwiftText.onBoardingTitle2,
                subtitle: SwiftText.onBoardingSubtitle2,
              ),
              OnBoardingPage(
                image: SwiftImages.onBoard3,
                title: SwiftText.onBoardingTitle3,
                subtitle: SwiftText.onBoardingSubtitle3,
              ),
            ],
          ),

          //Skip Button
          const SkipButton(),

          //Dot Navigation SmoothPageIndicator
          const OnBoardingDotNavigation(),

          // Circular Button
          const OnBoardingNextButton(),
        ],
      ),
    );
  }
}
