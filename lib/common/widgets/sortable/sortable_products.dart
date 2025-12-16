import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../utils/consts/sizes.dart';
import '../layouts/gridview_layout.dart';
import '../products/product_card/product_card_vertical.dart';
class KSortableProducts extends StatelessWidget {
  const KSortableProducts({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DropdownButtonFormField(
            decoration: InputDecoration(prefixIcon: Icon(Iconsax.sort_copy)),
            items: ['Name',"Higher price", 'Lower price', 'Newest', 'Popularity','Sale'].map((option)=> DropdownMenuItem(value: option,child: Text(option),)).toList(),
            onChanged: (value){}
        ),
        const SizedBox(height: KSizes.spaceBtwSections,),

        // Products
        KGridViewLayout(itemCount: 8, itemBuilder: (_,index) => const KProductCardVertical(),)

      ],
    );
  }
}