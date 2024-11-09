import 'package:flutter/widgets.dart';

import 'curved_edges.dart';

class SwiftCurvedEdgesWidget extends StatelessWidget {
  const SwiftCurvedEdgesWidget({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: SwiftCustomCurvedEdges(),
      child: child,
    );
  }
}
