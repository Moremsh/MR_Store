 import 'package:flutter/material.dart';

import '../../../../utils/consts/colors.dart';
import '../../../../utils/consts/image_strings.dart';
import '../../../../utils/consts/sizes.dart';
import '../../../../utils/helpers/helpers_function.dart';
import '../../images/rounded_image.dart';
import '../../texts/brand_title_with_verification_icon.dart';
import '../../texts/product_title_text.dart';
class KCartItem extends StatelessWidget {
  const KCartItem({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return Row(
      children: [
        // Product Image
        KRoundedImage(
          imageUrl: KImageStrings.productImage1,
          height: 50,
          width: 50,
          backGroundColor: dark
              ? KColors.darkerGrey
              : KColors.light,
          padding: EdgeInsetsGeometry.all(KSizes.sm),
        ),
        const SizedBox(width: KSizes.spaceBtwItems,),

        // Product Details
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KBrandTitleWithVerificationIcon(title: 'Nike',),
              KProductTitleText(title: 'Green Nike Air Shoes .', maxLines: 1,smallSize: false,),

              // Attributes
              Text.rich(
                  TextSpan(
                      children: [
                        TextSpan(text: "Color " ,style: Theme.of(context).textTheme.bodySmall),
                        TextSpan(text: "Green " ,style: Theme.of(context).textTheme.bodyLarge),
                        TextSpan(text: "Size " ,style: Theme.of(context).textTheme.bodySmall),
                        TextSpan(text: "EU 42 " ,style: Theme.of(context).textTheme.bodyLarge),
                      ]
                  )
              )
            ],
          ),
        )
      ],
    );
  }
}