import 'package:flutter/material.dart';

class SwiftSectionHeading extends StatelessWidget {
  const SwiftSectionHeading(
      {super.key,
      this.showActionButton = true,
      required this.title,
      this.buttonTitle = 'View all',
      this.onPressed,
      this.textColor});

  final Color? textColor;
  final bool showActionButton;
  final String title, buttonTitle;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context)
              .textTheme
              .headlineSmall!
              .apply(color: textColor),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (showActionButton)
          TextButton(
            onPressed: onPressed,
            child: Text(
              buttonTitle,
            ),
          ),
      ],
    );
  }
}
