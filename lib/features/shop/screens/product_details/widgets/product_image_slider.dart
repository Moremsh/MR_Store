import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../../../common/appbar/appbar.dart';
import '../../../../../common/widgets/custom_shapes/curved_edges/curved_edge_widget.dart';
import '../../../../../common/widgets/icons/circular_icon.dart';
import '../../../../../common/widgets/images/rounded_image.dart';
import '../../../../../utils/consts/colors.dart';
import '../../../../../utils/consts/image_strings.dart';
import '../../../../../utils/consts/sizes.dart';
class kProductImageSlider extends StatelessWidget {
  const kProductImageSlider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return kCurvedEdgedWidget(
        child: Container(
          color: dark ? KColors.darkerGrey : KColors.light,
          child: Stack(
            children: [

              // Main Image
              SizedBox(
                height: 400,
                child: Padding(
                  padding: const EdgeInsets.all(KSizes.productImageRadius * 2.5 ),
                  child: Center(
                      child: Image(image: AssetImage(KImageStrings.productImage10))
                  ),
                ),
              ),

              // Image Slider
              Positioned(
                bottom: 30 ,
                right: 0,
                left: KSizes.defaultSpace,
                child: SizedBox(
                  height: 80,
                  child: ListView.separated(
                      separatorBuilder: (_,__) => const SizedBox(width: KSizes.spaceBtwItems,),
                      itemCount: 8,
                      shrinkWrap: true,
                      physics: AlwaysScrollableScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (_,index) => KRoundedImage(
                          border: Border.all(color: KColors.primaryColor),
                          width: 80,
                          padding: const EdgeInsets.all(KSizes.sm),
                          imageUrl: KImageStrings.productImage1
                      )
                  ),
                ),
              ),

              // AppBar Icons
              KAppBar(
                showBackArrow: true,
                actions: [
                  KCirlceIcon(icon: Iconsax.heart , iconColor: Colors.red )
                ],
              )
            ],
          ),
        )
    );
  }
}