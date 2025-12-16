import 'package:ecommerce_app/common/appbar/appbar.dart';
import 'package:get/get.dart';
import 'package:ecommerce_app/common/appbar/ktabbar.dart';
import 'package:ecommerce_app/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:ecommerce_app/common/widgets/layouts/gridview_layout.dart';
import 'package:ecommerce_app/common/widgets/products/cart/cart_container.dart';
import 'package:ecommerce_app/common/widgets/texts/text_header.dart';
import 'package:ecommerce_app/features/shop/screens/all_brands/all_brands.dart';
import 'package:ecommerce_app/features/shop/screens/store/widgets/category_tab.dart';
import 'package:ecommerce_app/utils/consts/colors.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/brands/brand_card.dart';
import '../../../../utils/helpers/helpers_function.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: KAppBar(
          title: Text('Store'),
          actions: [
            kCartContainer(onPressed: (){})
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled){
            return [
              SliverAppBar(
                pinned: true,
                floating: true,
                backgroundColor: dark ? KColors.black : KColors.white,
                expandedHeight: 440,
                automaticallyImplyLeading: false,
                flexibleSpace: Padding(
                  padding: EdgeInsets.all(KSizes.defaultSpace),
                  child: ListView(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    children: [
                      // Search bar
                      const SizedBox(height: KSizes.spaceBtwItems,),
                      KSearchContainer(text: 'Search in Store' , showBorder: true,showBackground: false,padding: EdgeInsets.zero,),
                      const SizedBox(height: KSizes.spaceBtwSections,),

                      // Featured Brands Header
                      KTextHeader(title: "Featured Brands" , showBtn: true,onPressed: ()=> Get.to(()=>AllBrandsScreen()),),
                      const SizedBox(height: KSizes.spaceBtwItems,),

                      // Brand Container
                      KGridViewLayout(
                        mainAxisExtent: 80,
                        itemCount: 4,
                        itemBuilder: (_, index) {
                          return KBrandCard();
                        },
                      ),
                    ],
                  ),
                ),
                bottom: KTabBar(tabs: [
                  Tab(child: Text("Sports"),),
                  Tab(child: Text("Furniture"),),
                  Tab(child: Text("Clothes"),),
                  Tab(child: Text("Electronics"),),
                  Tab(child: Text("Cosmetics"),),
                ]
                ),
              )
            ];
          } ,
            body: TabBarView(
              children: [
                CategoryTab(),
                CategoryTab(),
                CategoryTab(),
                CategoryTab(),
                CategoryTab(),
              ],
            ),
        ),
      ),
    );
  }
}



