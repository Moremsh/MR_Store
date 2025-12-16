import 'package:ecommerce_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce_app/utils/consts/colors.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
class kSingleAddress extends StatelessWidget {
  const kSingleAddress({super.key, required this.selectedAddress});

  final bool selectedAddress ;

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return KRoundedContainer(
      padding: EdgeInsetsGeometry.all(KSizes.md),
      width: double.infinity,
      showBorder: true,
      backgroundColor: selectedAddress ? KColors.primaryColor.withOpacity(0.5) : Colors.transparent,
      borderColor: selectedAddress ? Colors.transparent : dark ? KColors.darkerGrey : KColors.grey,
      margin: EdgeInsets.only(bottom: KSizes.spaceBtwItems),
      child: Stack(
        children: [
          Positioned(
            right: 5,
            top: 0,
            child: Icon(
              selectedAddress ? Iconsax.tick_circle : null ,
              color: selectedAddress ? dark ? KColors.light.withOpacity(0.8) : KColors.dark.withOpacity(0.8) : null ,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Ahmed Emad' , style: Theme.of(context).textTheme.titleMedium,maxLines: 1,overflow: TextOverflow.ellipsis,),
              const SizedBox(height: KSizes.spaceBtwItems/2,),
              Text("+201024559405", maxLines: 1, overflow: TextOverflow.ellipsis,),
              const SizedBox(height: KSizes.spaceBtwItems/2,),
              Text("24 faisal Street , Haram , Giza , Egypt ",)
            ],
          )
        ],
      ),
    );
  }
}
