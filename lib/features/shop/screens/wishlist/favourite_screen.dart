import 'package:ecommerce_app/common/appbar/appbar.dart';
import 'package:ecommerce_app/common/widgets/icons/circular_icon.dart';
import 'package:ecommerce_app/common/widgets/layouts/gridview_layout.dart';
import 'package:ecommerce_app/common/widgets/products/product_card/product_card_vertical.dart';
import 'package:ecommerce_app/features/shop/screens/home/home_screen.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KAppBar(
        title: Text("Wishlist" , style: Theme.of(context).textTheme.headlineMedium,),
        actions: [
          KCirlceIcon(icon: Iconsax.add , onPressed: () => Get.to(HomeScreen()),)
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(KSizes.defaultSpace),
          child: Column(
            children: [
              KGridViewLayout(itemCount: 7, itemBuilder: (_, index) => const KProductCardVertical())
            ],
          ),
        ),
      ),
    );
  }
}
