import 'package:ecommerce_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce_app/common/widgets/images/rounded_image.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../../features/shop/screens/product_details/product_details.dart';
import '../../../../utils/consts/colors.dart';
import '../../../../utils/consts/image_strings.dart';
import '../../../styles/shadows.dart';
import '../../icons/circular_icon.dart';
import '../../texts/brand_title_with_verification_icon.dart';
import '../../texts/product_price.dart';
import '../../texts/product_title_text.dart';
class KProductCardVertical extends StatelessWidget {
  const KProductCardVertical({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: () => Get.to(ProductDetails()),
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(KSizes.productImageRadius),
          color: dark ? KColors.darkerGrey : Colors.white ,
          boxShadow: [KShadowstyle.verticalCardShadow]
        ),
        child: Column(
          children: [
            KRoundedContainer(
              backgroundColor: dark ? KColors.darkerGrey : KColors.light ,
              child: Stack(
                children: [
                  const KRoundedImage(imageUrl: KImageStrings.productImage1 , applyImageRadius: true  , backGroundColor: KColors.dark,),

                  // Image props
                  Positioned(
                    top: 10,
                    left: 5,
                    child: KRoundedContainer(
                      padding: const EdgeInsets.symmetric(horizontal: KSizes.sm , vertical: KSizes.xs),
                      radius: KSizes.sm,
                      backgroundColor: KColors.secondaryColor.withOpacity(0.9),
                      child: Text("20%" ,style: Theme.of(context).textTheme.labelLarge!.apply(color: Colors.black),),
                    ),
                  ) ,
                  Positioned(
                    top: 5 ,
                    right: 5 ,
                    child: const KCirlceIcon(icon: Iconsax.heart, iconColor: Colors.red,width: 35, height: 35,size: KSizes.md,)
                  ),
                ],
              ),
            ),
            const SizedBox(height: KSizes.spaceBtwItems / 2 ,),

            Padding(
              padding: const EdgeInsets.only(left: KSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Product Title
                  KProductTitleText(title:'Green Nike Air Shoes ',),
                  const SizedBox(height: KSizes.spaceBtwItems / 5 ,),
                  // Brand name
                  KBrandTitleWithVerificationIcon(
                    title: 'Nike ',
                  ),

                ],
              ),
            ),
            Spacer(),

            // Pricing Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: KProductPriceText(price: "35.75", currencySign: '\$',),
                ),
                Container(
                  decoration: const BoxDecoration(
                      color: KColors.dark,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(KSizes.cardRadiusMd),
                        bottomRight:Radius.circular(KSizes.productImageRadius),
                      )
                  ),
                  child: const SizedBox(
                      width: KSizes.iconLr*1.2,
                      height: KSizes.iconLr*1.2,
                      child: Center(child: Icon(Iconsax.add_copy , color: KColors.white,))
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}




