import 'package:ecommerce_app/common/appbar/appbar.dart';
import 'package:ecommerce_app/common/tiles/settings_menu_tile.dart';
import 'package:ecommerce_app/common/widgets/custom_shapes/containers/primary_header.dart';
import 'package:ecommerce_app/common/widgets/texts/text_header.dart';
import 'package:ecommerce_app/data/repositories/auth/auth_repository.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:get/get.dart';
import '../../../../common/tiles/user_profile_tile.dart';
import '../../../shop/screens/order/order_screen.dart';
import '../address/adress.dart';
import '../profile/profile_screen.dart';
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
             KPrimaryHeaderContainer(
               child: Column(
                 children: [

                   // App Bar
                   KAppBar(title: Text(
                       "Account",
                       style: Theme.of(context).textTheme.headlineMedium!.copyWith(color: Colors.white),
                     ),),
                   const SizedBox(height: KSizes.spaceBtwSections,),

                   // User profile card
                   KUserProfileTile(onPressed: ()=> Get.to(ProfileScreen()),),
                   const SizedBox(height: KSizes.spaceBtwSections,),
                 ],
               )
             ),
            const SizedBox(height: KSizes.spaceBtwItems,),

            // Body
            Padding(
              padding: EdgeInsets.all(KSizes.defaultSpace),
              child: Column(
                children: [
                  KTextHeader(title: "Account Settings", ),
                  const SizedBox(height: KSizes.spaceBtwItems,),

                  // account settings
                  kSettingsMenuTile(icon: Iconsax.safe_home_copy, title: "My Address", subTitle: "Set shopping deleviry address",onTap: ()=> Get.to(UserAddressScreen()),),
                  kSettingsMenuTile(icon: Iconsax.shopping_cart_copy, title: "My Cart", subTitle: "Add, remove products and move to checkout"),
                  kSettingsMenuTile(icon: Iconsax.bag_tick_copy, title: "My Orders", subTitle: "In-progress and Completed orders",onTap: ()=> Get.to(OrderScreen())),
                  kSettingsMenuTile(icon: Iconsax.bank_copy, title: "Bank Account", subTitle: "Withdraw balance to registered bank account"),
                  kSettingsMenuTile(icon: Iconsax.discount_shape_copy, title: "My Coupons", subTitle: "List of all discounted coupons"),
                  kSettingsMenuTile(icon: Iconsax.notification_copy, title: "Notifications", subTitle: "Set any kind of notification message"),
                  kSettingsMenuTile(icon: Iconsax.security_card_copy, title: "Account Privacy", subTitle: "Manage data usage and connected accounts"),
                  const SizedBox(height: KSizes.spaceBtwSections,),

                  // App Settings
                  KTextHeader(title: "App Settings",),
                  SizedBox(height: KSizes.spaceBtwItems,),
                  kSettingsMenuTile(icon: Iconsax.document_upload_copy, title: "Load Data", subTitle: "Upload data to your cloud Firebase"),
                  kSettingsMenuTile(icon: Iconsax.location_copy, title: "Location", subTitle: "Set recommendation based on location",trailing: Switch(value: false,onChanged: (bool value) {},)),
                  kSettingsMenuTile(icon: Iconsax.security_user_copy , title: "Safe Mode", subTitle: "Search result is safe for all ages",trailing: Switch(value: false,onChanged: (bool value) {},)),
                  kSettingsMenuTile(icon: Iconsax.image_copy, title: "HD Image Quality", subTitle: "Set image quality to be seen ", trailing: Switch(value: true,onChanged: (bool value) {},)),

                  // Logout Button
                  const SizedBox(height: KSizes.spaceBtwSections,),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(onPressed: () => AuthRepository.instance.logout(), child: const Text("Logout")),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
