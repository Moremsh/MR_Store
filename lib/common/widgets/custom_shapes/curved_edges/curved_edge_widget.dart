import 'package:flutter/material.dart';

import 'curved_edges.dart';
class kCurvedEdgedWidget extends StatelessWidget {
  const kCurvedEdgedWidget({
    super.key, required this.child,
  });

  final Widget child ;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: kCustomCurved(),
      child: child,
    );
  }
}