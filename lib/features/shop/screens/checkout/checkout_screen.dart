import 'package:ecommerce_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce_app/features/shop/screens/checkout/widget/billing_address.dart';
import 'package:ecommerce_app/features/shop/screens/checkout/widget/billing_payment.dart';
import 'package:ecommerce_app/features/shop/screens/checkout/widget/billing_amount.dart';
import 'package:ecommerce_app/features/shop/screens/home/widgets/bottom_navbar.dart';
import 'package:ecommerce_app/utils/consts/colors.dart';
import 'package:ecommerce_app/utils/consts/image_strings.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/appbar/appbar.dart';
import '../../../../common/widgets/products/cart/coupon_code.dart';
import '../../../../common/widgets/success_screen/success_screen.dart';
import '../../../../utils/helpers/helpers_function.dart';
import '../cart/widgets/cart_items.dart';
class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: KAppBar(
        showBackArrow: true,
        title: Text('Order Review', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(KSizes.defaultSpace),
          child: Column(
            children: [
              KCartItems(showAddRemoveButtons: false,),
              const SizedBox(height: KSizes.spaceBtwSections,),

              // Coupon Field
              KCouponCode(),
              const SizedBox(height: KSizes.spaceBtwSections,),

              // Billing
              KRoundedContainer(
                padding: EdgeInsets.all(KSizes.md),
                showBorder: true,
                backgroundColor: dark ? KColors.dark : Colors.white,
                child: Column(
                  children: [
                    // Pricing
                    KBillingAmount(),
                    const SizedBox(height: KSizes.spaceBtwItems,),

                    KBillingPayment(),
                    const SizedBox(height: KSizes.spaceBtwItems,),

                    KBillingAddress(),
                    const SizedBox(height: KSizes.spaceBtwItems,),
                    // Payment Methods
                  ],
                ),
              )
            ],
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom : KSizes.defaultSpace, right: KSizes.defaultSpace , left: KSizes.defaultSpace),
        child: ElevatedButton(onPressed: (){Get.to(()=>SuccessScreen(
          title: 'Payment Success',
          onPressed: () => Get.offAll(()=> BottomNavbarScreen()),
          image: KImageStrings.successfulPaymentIcon,
          subtitle: 'Your item will be shipped soon!',
        ));}, child: Text('Check Out \$272')),
      ),
    );
  }
}

