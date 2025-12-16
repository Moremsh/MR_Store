import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../../../utils/consts/colors.dart';
import '../../../../utils/consts/sizes.dart';
import '../../../../utils/helpers/helpers_function.dart';

class KSearchContainer extends StatelessWidget {
  const KSearchContainer({
    super.key, this.icon, required this.text,  this.showBackground = true, this.showBorder = true, this.onTap,this.padding = const EdgeInsets.symmetric(horizontal: KSizes.defaultSpace),
  });

  final IconData? icon ;
  final String text ;
  final bool showBackground , showBorder ;
  final VoidCallback? onTap ;
  final EdgeInsetsGeometry padding ;

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap ,
      child: Padding(
        padding: padding,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(KSizes.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(KSizes.cardRadiusLr),
            color: showBackground ? dark ? KColors.dark : KColors.light : Colors.transparent ,
            border: showBorder ? Border.all(color: dark ? KColors.darkContainer : KColors.grey) : null ,
          ),
          child: Row(
            children: [
              Icon(Iconsax.search_normal_1_copy , color: KColors.darkGrey,),
              const SizedBox(width: KSizes.spaceBtwItems,),
              Text(text , style: Theme.of(context).textTheme.bodySmall!.apply(color: dark ? KColors.darkGrey : Colors.black.withOpacity(0.5),))
            ],
          ),
        ),
      ),
    );
  }
}