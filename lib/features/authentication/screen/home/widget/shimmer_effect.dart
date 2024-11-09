import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';

class SwiftShimmerEffect extends StatelessWidget {
  const SwiftShimmerEffect({
    super.key,
    required this.height,
    required this.width,
    this.radius = 15,
  });

  final double height, width, radius;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: SwiftColors.white,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}
