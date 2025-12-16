import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';

import '../../../utils/consts/colors.dart';
import '../../../utils/consts/sizes.dart';
class KCirlceIcon extends StatelessWidget {
  const KCirlceIcon({
    super.key,
    this.width,
    this.height,
    this.size = KSizes.lr,
    this.backgroundColor,
    this.iconColor,
    required this.icon,
    this.onPressed,
  });

  final double? width , height , size ;
  final Color? backgroundColor , iconColor ;
  final IconData icon ;
  final VoidCallback? onPressed ;

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor != null ?  backgroundColor! : dark ? KColors.black.withOpacity(0.9) : KColors.light.withOpacity(0.9),
        borderRadius: BorderRadius.circular(100)
      ),
      child: IconButton(onPressed: onPressed,icon: Icon(icon , size: size, color: iconColor,) ,),
    );
  }
}
