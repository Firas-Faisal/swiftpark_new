import 'package:flutter/material.dart';
import 'package:swiftpark_new/utils/constants/image_strings.dart';

class SwiftLoginHeader extends StatelessWidget {
  const SwiftLoginHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(
          height: 150,
          image: AssetImage(SwiftImages.appLogo),
        ),
        /*Text(SwiftText.login,
            style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(
          height: TSizes.sm,
        ),
        Text(SwiftText.login,
            style: Theme.of(context).textTheme.headlineSmall),*/
      ],
    );
  }
}
