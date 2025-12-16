import 'package:flutter/material.dart';

import '../../../../../common/widgets/products/cart/add_remove_quantity_btns.dart';
import '../../../../../common/widgets/products/cart/cart_item.dart';
import '../../../../../common/widgets/texts/product_price.dart';
import '../../../../../utils/consts/sizes.dart';
class KCartItems extends StatelessWidget {
  const KCartItems({
    super.key,
    this.showAddRemoveButtons = true,
  });
  
  final bool showAddRemoveButtons ;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemBuilder: (_, index) => Column(
        children: [
          KCartItem(),
          if(showAddRemoveButtons) const SizedBox(height: KSizes.spaceBtwItems,),

          if(showAddRemoveButtons)
          Row(
            children: [
              // Extra space
              const SizedBox(width: 65,),

              // Add , Remove Btn
              KAddRemoveQuantityButtons(),
              const Spacer(),

              KProductPriceText(price: '256'),
            ],
          ),

        ],
      ),
      separatorBuilder: (_, _) => const SizedBox(height: KSizes.spaceBtwSections),
      itemCount: 2,
    );
  }
}