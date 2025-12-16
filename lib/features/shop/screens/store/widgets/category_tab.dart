import 'package:ecommerce_app/common/widgets/layouts/gridview_layout.dart';
import 'package:ecommerce_app/common/widgets/products/product_card/product_card_vertical.dart';
import 'package:ecommerce_app/common/widgets/texts/text_header.dart';
import 'package:flutter/material.dart';

import '../../../../../common/widgets/brands/brand_showcase.dart';
import '../../../../../utils/consts/image_strings.dart';
import '../../../../../utils/consts/sizes.dart';

class CategoryTab extends StatelessWidget {
  const CategoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: EdgeInsets.all(KSizes.defaultSpace),
          child: Column(
            children: [
              // Brand Showcase
              kBrandShowCase(images: [KImageStrings.productImage65, KImageStrings.productImage22, KImageStrings.productImage5,],),
              const SizedBox(height: KSizes.spaceBtwItems),

              // Header title
              KTextHeader(title: "You might like", showBtn: true),

              // Products GridView
              KGridViewLayout(itemCount: 4, itemBuilder: (_, index) => KProductCardVertical(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
