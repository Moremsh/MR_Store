import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
class KBillingAmount extends StatelessWidget {
  const KBillingAmount({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text('Subtotal', style: Theme.of(context).textTheme.bodyMedium,),
            Spacer(),
            Text('\$256.0',style: Theme.of(context).textTheme.bodyMedium,)
          ],
        ),
        const SizedBox(height: KSizes.spaceBtwItems/2,),
        // Shipping fees
        Row(
          children: [
            Text('Shipping fees', style: Theme.of(context).textTheme.bodyMedium,),
            Spacer(),
            Text('\$6.0', style: Theme.of(context).textTheme.labelLarge, )
          ],
        ),
        const SizedBox(height: KSizes.spaceBtwItems/2,),
        // Tax fee
        Row(
          children: [
            Text('Tax fee', style: Theme.of(context).textTheme.bodyMedium,),
            Spacer(),
            Text('\$6.0', style: Theme.of(context).textTheme.labelLarge,)
          ],
        ),
        const SizedBox(height: KSizes.spaceBtwItems/2,),
        // Total Price
        Row(
          children: [
            Text('Order Total', style: Theme.of(context).textTheme.bodyMedium,),
            Spacer(),
            Text('\$272' , style: Theme.of(context).textTheme.titleMedium,)
          ],
        ),
        const SizedBox(height: KSizes.spaceBtwItems/2,),
      ],
    );
  }
}
