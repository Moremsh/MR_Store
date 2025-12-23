import 'package:flutter/material.dart';

import '../../../utils/consts/sizes.dart';
class KCircularImage extends StatelessWidget {
  const KCircularImage({
    super.key,
    this.width  = 56 ,
    this.height = 56 ,
    this.padding = KSizes.sm,
    this.isNetworkImage = false,
    required this.image,
    this.backgroundColor,
    this.overlayColor,
    this.fit = BoxFit.cover,
  });

  final double? width , height , padding  ;
  final bool isNetworkImage ;
  final String image ;
  final Color? backgroundColor ;
  final Color? overlayColor ;
  final BoxFit? fit ;


  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(KSizes.sm),
      decoration: BoxDecoration(
        color: backgroundColor ,
        borderRadius: BorderRadius.circular(100),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(180),
        child: Center(
          child: Image(
            width: width,
            height: height,
            image: isNetworkImage ? NetworkImage(image) : AssetImage(image) as ImageProvider,
            color: overlayColor,
            fit: fit,
          ),
        ),
      ),
    );
  }
}

