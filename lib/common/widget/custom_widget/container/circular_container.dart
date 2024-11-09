import 'package:flutter/material.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';

class SwiftCircularContainer extends StatelessWidget {
  const SwiftCircularContainer({
    super.key,
    this.width = 400,
    this.height = 400,
    this.radius = 400,
    this.padding = 0,
    this.child,
    this.backgroundColor = SwiftColors.white,
    this.margin,
  });

  final double? width;
  final double? height;
  final double radius;
  final double padding;
  final Widget? child;
  final EdgeInsets? margin;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: SwiftColors.textWhite.withOpacity(0.1),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: child,
    );
  }
}
