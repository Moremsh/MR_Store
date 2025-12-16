import 'package:ecommerce_app/common/appbar/appbar.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
import '../checkout/checkout_screen.dart';
import 'widgets/cart_items.dart';
import 'package:get/get.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KAppBar(
        showBackArrow: true,
        title: Text('Cart', style: Theme.of(context).textTheme.headlineMedium),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.only(bottom: KSizes.defaultSpace, right: KSizes.defaultSpace , left: KSizes.defaultSpace, top: KSizes.md),
        child: KCartItems(),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom : KSizes.defaultSpace, right: KSizes.defaultSpace , left: KSizes.defaultSpace),
        child: ElevatedButton(onPressed: (){Get.to(()=>CheckoutScreen());}, child: Text('Check Out \$256')),
      ),
    );
  }
}



