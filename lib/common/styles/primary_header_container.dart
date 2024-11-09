import 'package:flutter/widgets.dart';
import 'package:swiftpark_new/common/widget/custom_widget/container/circular_container.dart';

import 'package:swiftpark_new/features/authentication/screen/onboarding/widgets/curved_edges_widget.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';

class SwiftPrimaryHeaderContainer extends StatelessWidget {
  const SwiftPrimaryHeaderContainer(
      {super.key, required this.child, this.color = SwiftColors.primary});

  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SwiftCurvedEdgesWidget(
      child: SizedBox(
        child: Container(
          color: color,
          child: Stack(
            children: [
              //Background custom shape
              Positioned(
                top: -150,
                right: -250,
                child: SwiftCircularContainer(
                  backgroundColor: SwiftColors.textWhite.withOpacity(0.1),
                ),
              ),
              Positioned(
                top: 180,
                right: -308,
                child: SwiftCircularContainer(
                  backgroundColor: SwiftColors.textWhite.withOpacity(0.1),
                ),
              ),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
