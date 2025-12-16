import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../../utils/consts/colors.dart';
import '../../../../utils/consts/sizes.dart';
import '../../../../utils/helpers/helpers_function.dart';
import '../../icons/circular_icon.dart';
class KAddRemoveQuantityButtons extends StatelessWidget {
  const KAddRemoveQuantityButtons({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        KCirlceIcon(
          icon: Iconsax.minus_copy,
          backgroundColor: dark ? KColors.darkerGrey : KColors.light,
          size: KSizes.md,
          height: 35,
          width: 35,
          iconColor: dark ? Colors.white : Colors.black,
        ),

        const SizedBox(width: KSizes.spaceBtwItems),
        const Text("2"),
        const SizedBox(width: KSizes.spaceBtwItems),

        KCirlceIcon(
          icon: Iconsax.add_copy,
          size: KSizes.md,
          backgroundColor: KColors.primaryColor,
          height: 35,
          width: 35,
          iconColor: Colors.white,
        ),
      ],
    );
  }
}