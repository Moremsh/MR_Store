import 'package:ecommerce_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce_app/common/widgets/texts/product_price.dart';
import 'package:ecommerce_app/common/widgets/texts/product_title_text.dart';
import 'package:ecommerce_app/common/widgets/texts/text_header.dart';
import 'package:ecommerce_app/utils/consts/colors.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';

import '../../../../../common/widgets/chips/choice_chip.dart';

class kProductAttributes extends StatelessWidget {
  const kProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        KRoundedContainer(
          padding: EdgeInsets.all(KSizes.md),
          backgroundColor: dark ? KColors.darkGrey : KColors.grey,
          child: Column(
            children: [
              // Variation
              Row(
                children: [
                  KTextHeader(
                    title: "Variation",
                    padding: EdgeInsetsGeometry.zero,
                  ),
                  const SizedBox(width: KSizes.spaceBtwItems),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const KProductTitleText(
                            title: 'Price:',
                            smallSize: true,
                          ),
                          const SizedBox(width: KSizes.spaceBtwItems / 2),
                          // Actual price
                          Text(
                            '\$25',
                            style: Theme.of(context).textTheme.titleSmall!
                                .apply(decoration: TextDecoration.lineThrough),
                          ),
                          const SizedBox(width: KSizes.spaceBtwItems / 2),
                          // Sale Price
                          KProductPriceText(price: '20', isLarge: true),
                        ],
                      ),
                      Row(
                        children: [
                          const KProductTitleText(
                            title: 'Stock:',
                            smallSize: true,
                          ),
                          const SizedBox(width: KSizes.spaceBtwItems / 2),
                          Text(
                            'In Stock',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: KSizes.spaceBtwItems),

              // Variation Description
              const KProductTitleText(
                title:
                    "This is a description for this product_details and it can go for 4 Lines",
                maxLines: 4,
              ),
            ],
          ),
        ),
        const SizedBox(height: KSizes.spaceBtwSections),

        // Color Choices
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            KTextHeader(title: "Colors"),
            const SizedBox(height: KSizes.spaceBtwItems / 2),

            Wrap(
              spacing: 8,
              children: [
                kChoiceChip(title: 'Green', selected: true,onSelected: (value){},),
                kChoiceChip(title: 'Yellow', selected: false,onSelected: (value){},),
                kChoiceChip(title: 'Red', selected: false,onSelected: (value){},),
              ],
            ),
          ],
        ),
        const SizedBox(height: KSizes.spaceBtwItems,),
        // Size Choices
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            KTextHeader(title: "Sizes"),
            const SizedBox(height: KSizes.spaceBtwItems / 2),
            Wrap(
              spacing: 8,
              children: [
                kChoiceChip(title: 'EU 34', selected: true,onSelected: (value){},),
                kChoiceChip(title: 'EU 36', selected: false,onSelected: (value){},),
                kChoiceChip(title: 'EU 38', selected: false,onSelected: (value){},),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
