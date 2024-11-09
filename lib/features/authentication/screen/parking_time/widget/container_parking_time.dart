import 'package:flutter/material.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';

class ContainerParkingTime extends StatelessWidget {
  const ContainerParkingTime({
    super.key,
    required this.text,
    required BoxDecoration decoration,
    required TextStyle textStyle,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12), // Rounded corners
        border: Border.all(
          color: SwiftColors.primary,
          width: 2.0,
        ),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
      ),
    );
  }
}
