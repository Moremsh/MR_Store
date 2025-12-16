import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';

import '../../../utils/consts/colors.dart';
import '../../../utils/consts/enums.dart';
import '../../../utils/consts/sizes.dart';
import '../custom_shapes/containers/rounded_container.dart';
import '../images/circular_image.dart';
import '../texts/brand_title_with_verification_icon.dart';
class KBrandCard extends StatelessWidget {
  const KBrandCard({
    super.key,
    this.showBorder = true,
    this.onTap ,
  });

  final bool showBorder ;
  final VoidCallback? onTap ;
  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: KRoundedContainer(
        padding: EdgeInsets.all(KSizes.sm),
        showBorder: showBorder,
        backgroundColor: Colors.transparent,
        child: Row(
          children: [
            Flexible(
              child: KCircularImage(
                image: 'assets/images/brands/nike.png',
                backgroundColor: dark ? KColors.black : KColors.white ,
                overlayColor: dark ? KColors.white : KColors.black,
              ),
            ),
            const SizedBox(width: KSizes.spaceBtwItems / 2,),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const KBrandTitleWithVerificationIcon(title: "Nike", fontSize: TextSizes.large,),
                  Text('265 Products' , style: Theme.of(context).textTheme.labelMedium, overflow: TextOverflow.ellipsis,)
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}