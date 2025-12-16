import 'package:ecommerce_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce_app/common/widgets/images/rounded_image.dart';
import 'package:ecommerce_app/common/widgets/texts/brand_title_with_verification_icon.dart';
import 'package:ecommerce_app/common/widgets/texts/product_price.dart';
import 'package:ecommerce_app/utils/consts/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../../../utils/consts/colors.dart';
import '../../../../utils/consts/sizes.dart';
import '../../../../utils/helpers/helpers_function.dart';
import '../../icons/circular_icon.dart';
import '../../texts/product_title_text.dart';

class KProductCardHorizontal extends StatelessWidget {
  const KProductCardHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return Container(
        width: 320,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(KSizes.productImageRadius),
            color: dark ? KColors.darkerGrey : KColors.lightContainer ,
        ),
        child: Row(
          children: [
            // Product Stack image
            KRoundedContainer(
              height: 115 ,
              padding: EdgeInsets.all(KSizes.md),
              backgroundColor: dark ? KColors.dark : KColors.white,
              child: Stack(
                children: [
                  const SizedBox(
                    width: 120,
                    height: 115,
                    child: KRoundedImage(
                      backGroundColor: Colors.white,
                      fit: BoxFit.cover,
                      applyImageRadius: true,
                      imageUrl: KImageStrings.productImage1
                    ),
                  ),

                  Positioned(
                    top: 0,
                    left: 5,
                    child: KRoundedContainer(
                      padding: const EdgeInsets.symmetric(horizontal: KSizes.sm , vertical: KSizes.xs),
                      radius: KSizes.sm,
                      backgroundColor: KColors.secondaryColor.withOpacity(0.9),
                      child: Text("20%" ,style: Theme.of(context).textTheme.labelLarge!.apply(color: Colors.black),),
                    ),
                  ) ,
                  Positioned(
                      top:0 ,
                      right: 5 ,
                      child: const KCirlceIcon(icon: Iconsax.heart, iconColor: Colors.red,width: 35, height: 35,size: KSizes.md,)
                  ),
                ],
              ),
            ),

            // Product details
            SizedBox(
              width: 165,
              child: Padding(
                padding: const EdgeInsets.only(top: KSizes.sm,left: KSizes.sm),
                child: Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const KProductTitleText(title:'Green Nike Air Shoes ',smallSize: true,maxLines: 2,),
                        const KBrandTitleWithVerificationIcon(title: "Nike" ,),
                      ],
                    ),
                    Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(child: const KProductPriceText(price: '256',isLarge: false,)),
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
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
    );
  }
}
