import 'package:flutter/material.dart';

class ParkingButton extends StatelessWidget {
  const ParkingButton({super.key, required this.text});

  final Widget text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80, // Adjust the width to fit your design
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: Colors.green, // Button color
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Center(child: text),
    );
  }
}
