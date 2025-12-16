import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../utils/consts/colors.dart';
import '../../../utils/consts/enums.dart';
import '../../../utils/consts/sizes.dart';
import 'brand_title.dart';
class KBrandTitleWithVerificationIcon extends StatelessWidget {
  const KBrandTitleWithVerificationIcon({
    super.key,
    required this.title,
     this.maxLines = 1 ,
     this.textColor,
     this.iconColor = KColors.primaryColor,
     this.textAlign = TextAlign.center,
     this.fontSize = TextSizes.small,
  });

  final String title ;
  final int maxLines ;
  final Color? textColor , iconColor ;
  final TextAlign textAlign ;
  final TextSizes fontSize ;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: KBrandTitle(
            fontSize: fontSize,
            color: textColor,
            maxLines: maxLines,
            textAlign: textAlign,
            title: title,
          ),
        ),
        const SizedBox(width: KSizes.spaceBtwItems / 4,),
        Icon(Iconsax.verify ,size: KSizes.sm, color: iconColor, )
      ],
    );
  }
}
