import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';


// Widget to show animation loader
class SwiftAnimationLoaderWidget extends StatelessWidget {
  /// Default Constructor for the SwiftAnimationLoaderWidget
  ///
  /// Parameters:
  /// - text: The text to be displayed below the animation
  /// - animation: The lottie animation to be shown
  /// - showAction: A boolean to show or hide the action button
  /// - actionText: The text to be displayed on the action button
  /// - onActionPressed: The function to be called when the action button is pressed

  const SwiftAnimationLoaderWidget(
      {super.key,
      required this.text,
      required this.animation,
      this.showAction = false,
      this.actionText,
      this.onActionPressed});

  final String text;
  final String animation;
  final bool showAction;
  final String? actionText;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Lottie Animation
          Lottie.asset(animation,
              width: MediaQuery.of(context).size.width * 0.8),
          const SizedBox(height: SwiftSizes.defaultSpace),
          Text(
            text,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: SwiftSizes.defaultSpace),
          showAction
              ? SizedBox(
                  width: 250,
                  child: OutlinedButton(
                    onPressed: onActionPressed,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: SwiftColors.dark,
                    ),
                    child: Text(
                      actionText!,
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: SwiftColors.white,
                          ),
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
