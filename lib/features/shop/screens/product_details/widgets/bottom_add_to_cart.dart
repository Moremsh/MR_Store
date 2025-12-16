import 'package:ecommerce_app/common/widgets/icons/circular_icon.dart';
import 'package:ecommerce_app/utils/consts/colors.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
class KBottomAddToCart extends StatelessWidget {
  const KBottomAddToCart({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: KSizes.defaultSpace , vertical: KSizes.defaultSpace/2),
      decoration: BoxDecoration(
        color: dark ? KColors.darkerGrey : KColors.light,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(KSizes.cardRadiusLr),
          topRight: Radius.circular(KSizes.cardRadiusLr),
        )
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          
          Row(
            children: [
              KCirlceIcon(
                icon: Iconsax.minus_copy,
                backgroundColor: KColors.darkGrey,
                height: 50,
                width: 50,
                iconColor: Colors.white,
              ),
              
              const SizedBox(width: KSizes.spaceBtwItems),
              const Text("2"),
              const SizedBox(width: KSizes.spaceBtwItems),
              
              KCirlceIcon(
                icon: Iconsax.add_copy,
                backgroundColor: KColors.darkerGrey,
                height: 50,
                width: 50,
                iconColor: Colors.white,
              ),
            ],
          ),
          ElevatedButton(
            onPressed: (){},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.black , padding: const EdgeInsets.all(KSizes.md), side: const BorderSide(color: Colors.black)),
            child: const Text("Add To Cart"),
          )
        ],
      ),
    );
  }
}
