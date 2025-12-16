import 'package:ecommerce_app/utils/consts/colors.dart';
import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';

import '../../../utils/consts/sizes.dart';
class KRoundedImage extends StatelessWidget {
  const KRoundedImage({
    super.key,
    this.width,
    this.height,
    required this.imageUrl,
    this.onTap,
    this.radius = KSizes.md,
    this.fit = BoxFit.contain,
    this.isNetworkImage = false,
    this.padding = const EdgeInsets.all(KSizes.sm) ,
    this.backGroundColor,
    this.applyImageRadius = true,
    this.border,
  });

  final double? width , height ;
  final String imageUrl ;
  final VoidCallback? onTap ;
  final double radius ;
  final BoxFit? fit ;
  final bool isNetworkImage , applyImageRadius ;
  final EdgeInsetsGeometry? padding ;
  final Color? backGroundColor ;
  final Border? border ;


  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap ,
      child: Container(
        padding: padding,
        width: width,
        height: height,
        decoration: BoxDecoration(
            border: border ,
            color: backGroundColor != null ?  backGroundColor! : dark ? KColors.black.withOpacity(0.9) : KColors.light.withOpacity(0.9),
            borderRadius: BorderRadius.circular(radius)),
        child: ClipRRect(
            borderRadius: applyImageRadius ? BorderRadius.circular(radius) : BorderRadius.zero,
            child: Image(
              image: isNetworkImage ? NetworkImage(imageUrl) : AssetImage(imageUrl) as ImageProvider ,
              fit: fit,
            )
        ),
      ),
    );
  }
}