import 'package:flutter/material.dart';

import '../../../utils/consts/colors.dart';
import '../../../utils/consts/sizes.dart';

/// A circular loader widget with customizable foreground and background colors.
class KCircularLoader extends StatelessWidget {

  const KCircularLoader({
    super.key,
    this.foregroundColor = KColors.white,
    this.backgroundColor = KColors.primaryColor,
  });

  final Color? foregroundColor;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(KSizes.lr),
      decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle), // Circular background
      child: Center(
        child: CircularProgressIndicator(color: foregroundColor, backgroundColor: Colors.transparent), // Circular loader
      ),
    );
  }
}