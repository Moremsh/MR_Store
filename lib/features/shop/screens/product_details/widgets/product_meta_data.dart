import 'package:ecommerce_app/common/widgets/images/circular_image.dart';
import 'package:ecommerce_app/common/widgets/texts/brand_title_with_verification_icon.dart';
import 'package:ecommerce_app/common/widgets/texts/product_price.dart';
import 'package:ecommerce_app/common/widgets/texts/product_title_text.dart';
import 'package:ecommerce_app/utils/consts/enums.dart';
import 'package:ecommerce_app/utils/consts/image_strings.dart';
import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';

import '../../../../../common/widgets/custom_shapes/containers/rounded_container.dart';
import '../../../../../utils/consts/colors.dart';
import '../../../../../utils/consts/sizes.dart';
class kProductMetaData extends StatelessWidget {
  const kProductMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Pricing
        Row(
          children: [
            // Sale Tag
            KRoundedContainer(
              padding: const EdgeInsets.symmetric(horizontal: KSizes.sm , vertical: KSizes.xs),
              radius: KSizes.sm,
              backgroundColor: KColors.secondaryColor.withOpacity(0.9),
              child: Text("20%" ,style: Theme.of(context).textTheme.labelLarge!.apply(color: Colors.black),),
            ),
            const SizedBox(width: KSizes.spaceBtwItems / 1.5,),
            
            // Price
            Text('\$250' , style: Theme.of(context).textTheme.titleSmall!.apply(decoration: TextDecoration.lineThrough),),
            const SizedBox(width: KSizes.spaceBtwItems / 1.5,),
            KProductPriceText(price: "175", currencySign: '\$', isLarge: true, ),
          ],
        ),
        const SizedBox(height: KSizes.spaceBtwItems/1.5,),

        // Title
        KProductTitleText(title: "Nike Air Sports Shoes"),
        const SizedBox(height: KSizes.spaceBtwItems/1.5,),
        
        // Status
        Row(
          children: [
            Text("Status "),
            const SizedBox(width: KSizes.spaceBtwItems / 1.5,),
            Text("In Stock", style: Theme.of(context).textTheme.titleMedium,)
          ],
        ),
        const SizedBox(height: KSizes.spaceBtwItems/1.5,),
        
        // Brand
        Row(
          children: [
            KCircularImage(image: KImageStrings.nikeLogo , overlayColor: dark ? Colors.white : Colors.black, height: 32, width: 32,),
            const KBrandTitleWithVerificationIcon(title: "Nike" , fontSize:TextSizes.medium,),
          ],
        )
      ],
    );
  }
}
