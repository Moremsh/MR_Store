import 'package:flutter/material.dart';

import '../../../utils/consts/colors.dart';
import '../../../utils/consts/sizes.dart';
import '../../../utils/helpers/helpers_function.dart';
import '../custom_shapes/containers/rounded_container.dart';
import 'brand_card.dart';
class kBrandShowCase extends StatelessWidget {
  const kBrandShowCase({
    super.key, required this.images,
  });

  final List<String> images ;

  @override
  Widget build(BuildContext context) {
    return KRoundedContainer(
      padding: EdgeInsets.all(KSizes.md),
      backgroundColor: Colors.transparent,
      borderColor: KColors.darkGrey,
      showBorder: true,
      margin: EdgeInsets.only(bottom: KSizes.spaceBtwItems),
      child: Column(
        children: [
          // Brand Card
          KBrandCard(showBorder: false,),
          const SizedBox(height: KSizes.spaceBtwItems,),

          // Products Row
          Row(
            children: images.map((image)=>kBrandTopProductImageWidget(image, context)).toList(),
          ),

        ],
      ),
    );
  }

  Widget kBrandTopProductImageWidget(String image , context){
    final dark = KHelperFunctions.isDarkMode(context);
    return Expanded(
      child: KRoundedContainer(
        height: 100,
        backgroundColor: dark ? KColors.black : KColors.light,
        padding: EdgeInsets.all(KSizes.sm),
        margin: EdgeInsets.only(right: KSizes.sm),
        child: Image(image: AssetImage(image)),
      ),
    );
  }

}