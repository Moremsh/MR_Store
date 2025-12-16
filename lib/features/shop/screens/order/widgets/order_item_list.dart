import 'package:ecommerce_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce_app/utils/consts/colors.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../../../utils/helpers/helpers_function.dart';

class KOrderItemList extends StatelessWidget {
  const KOrderItemList({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return ListView.separated(
      itemCount: 5,
      separatorBuilder: (_, __) => const SizedBox(height: KSizes.spaceBtwItems,),
      itemBuilder: (_, index) => KRoundedContainer(
        showBorder: true,
        backgroundColor: dark ? KColors.dark : KColors.light,
        child: Padding(
          padding: const EdgeInsets.all(KSizes.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [

                  const Icon(Iconsax.ship_copy),
                  const SizedBox(width: KSizes.spaceBtwItems/2,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Processing' , style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: KColors.primaryColor),),
                      Text("08 Oct 2025" , style: Theme.of(context).textTheme.titleMedium,)
                    ],
                  ),
                  const Spacer(),
                  IconButton(icon: const Icon(Icons.keyboard_arrow_right_outlined), onPressed: (){}),
                ],
              ),
              const SizedBox(height: KSizes.spaceBtwItems,),

              Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [

                        const Icon(Iconsax.tag_copy),
                        const SizedBox(width: KSizes.spaceBtwItems/2,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Order' , style: Theme.of(context).textTheme.labelMedium),
                            Text("[#42574]" , style: Theme.of(context).textTheme.bodyMedium,)
                          ],
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        const Icon(Iconsax.calendar_copy),
                        const SizedBox(width: KSizes.spaceBtwItems/2,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Shipping Date' , style: Theme.of(context).textTheme.labelMedium),
                            Text("08 Oct 2025" , style: Theme.of(context).textTheme.bodyMedium,)
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }
}
