import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:swiftpark_new/common/styles/spacing_styles.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';
import 'package:swiftpark_new/utils/constants/text_strings.dart';


class SuccessScreen extends StatelessWidget {
  const SuccessScreen(
      {super.key,
      required this.image,
      required this.title,
      required this.subTitle,
      required this.onPressed});

  final String image, title, subTitle;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: SwiftSpacingstyle.paddingWithAppBarHeight * 2,
          child: Column(
            children: [
              //image
              Lottie.asset(image,
                  width: MediaQuery.of(context).size.width * 0.6),
              const SizedBox(
                height: SwiftSizes.spaceBtwSections,
              ),
              //title and subtitle
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(
                height: SwiftSizes.spaceBtwItems,
              ),

              Text(
                subTitle,
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(
                height: SwiftSizes.spaceBtwSections,
              ),
              //button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: SwiftColors.primary,
                  ),
                  child: const Text(SwiftText.buttonContinue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
