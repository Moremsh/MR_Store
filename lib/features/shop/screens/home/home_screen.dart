import 'package:ecommerce_app/features/shop/screens/all_products/all_product_screen.dart';
import 'package:ecommerce_app/features/shop/screens/home/widgets/carousel_slider.dart';
import 'package:ecommerce_app/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:ecommerce_app/features/shop/screens/home/widgets/category_list.dart';
import 'package:ecommerce_app/utils/consts/image_strings.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/custom_shapes/containers/primary_header.dart';
import '../../../../common/widgets/custom_shapes/containers/search_container.dart';
import '../../../../common/widgets/layouts/gridview_layout.dart';
import '../../../../common/widgets/products/product_card/product_card_vertical.dart';
import '../../../../common/widgets/texts/text_header.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header .
            KPrimaryHeaderContainer(child: Column(
                children: [
                  //AppBar
                  KHomeAppBar(),
                  const SizedBox(height: KSizes.spaceBtwItems,),

                  // Search Bar
                  KSearchContainer(text: "Search in store", ),
                  const SizedBox(height: KSizes.spaceBtwItems,),

                  // Categories
                  KTextHeader(padding: EdgeInsetsGeometry.only(left: KSizes.defaultSpace, top: KSizes.spaceBtwItems),title: "Popular Categories",),
                  const SizedBox(height: KSizes.spaceBtwItems,),

                  // Categories List
                  CategoryList(),

                ],
              )),
        
            // Body .
            Padding(
              padding: const EdgeInsets.all(KSizes.defaultSpace),
              child: Column(
                children: [
        
                  // Carousel banner
                  kCarouselSlider(banners: [
                    KImageStrings.promoBanner3,
                    KImageStrings.promoBanner2,
                    KImageStrings.promoBanner1,
                  ],),
                  const SizedBox(height: KSizes.spaceBtwSections,),

                  KTextHeader(title: "Popular Products" , showBtn: true, onPressed: ()=> Get.to(()=>AllProductScreen()),),
                  const SizedBox(height: KSizes.spaceBtwItems,),
                  // Popular Products
                  KGridViewLayout(itemBuilder : (_, index) => KProductCardVertical(),itemCount: 6,)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}















