import 'package:ecommerce_app/common/appbar/appbar.dart';
import 'package:ecommerce_app/common/widgets/brands/brand_card.dart';
import 'package:ecommerce_app/common/widgets/sortable/sortable_products.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
class BrandProductsScreen extends StatelessWidget {
  const BrandProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KAppBar(title: Text("Nike"),showBackArrow: true,),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(KSizes.defaultSpace),
        child: Column(
            children: [
              KBrandCard(),
              const SizedBox(height: KSizes.spaceBtwSections,),

              KSortableProducts()
          ],
        ),
        ),
      ),
    );
  }
}
