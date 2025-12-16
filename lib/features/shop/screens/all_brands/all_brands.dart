import 'package:ecommerce_app/common/appbar/appbar.dart';
import 'package:ecommerce_app/common/widgets/brands/brand_card.dart';
import 'package:ecommerce_app/common/widgets/layouts/gridview_layout.dart';
import 'package:ecommerce_app/common/widgets/texts/text_header.dart';
import 'package:ecommerce_app/features/shop/screens/all_brands/brand_products.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class AllBrandsScreen extends StatelessWidget {
  const AllBrandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KAppBar(title: Text('Brands'),showBackArrow: true,),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(KSizes.defaultSpace),
          child: Column(
            children: [
              KTextHeader(title: "Brands",),
              const SizedBox(height: KSizes.spaceBtwItems,),
              KGridViewLayout(itemCount: 8, itemBuilder: (_,index) => KBrandCard(onTap: () => Get.to(()=>BrandProductsScreen()),),mainAxisExtent: 80,)
            ],
          ),
        ),
      ) ,
    );
  }
}
