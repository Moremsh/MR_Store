import 'package:ecommerce_app/features/shop/screens/wishlist/favourite_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../../../../utils/helpers/helpers_function.dart';
import '../../../../personalization/screens/settings/settings.dart';
import '../../store/store_screen.dart';
import '../home_screen.dart';

class BottomNavbarScreen extends StatelessWidget {
  const BottomNavbarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NavController = Get.put(NavigatorController());
    final dark = KHelperFunctions.isDarkMode(context);
    return Scaffold(
      bottomNavigationBar: Obx(
          () => NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(Iconsax.home_1_copy), label: "Home"),
            NavigationDestination(icon: Icon(Iconsax.shop_copy), label: "Store"),
            NavigationDestination(icon: Icon(Iconsax.heart_copy), label: "WishList"),
            NavigationDestination(icon: Icon(Iconsax.user_copy), label: "Profile"),
          ],
          height: 80,
          elevation: 0,
          backgroundColor: dark ? Colors.black : Colors.white,
          indicatorColor: dark ? Colors.white.withOpacity(.1) : Colors.black.withOpacity(.1),
          selectedIndex: NavController.selectedIndex.value,
          onDestinationSelected: (index) => NavController.selectedIndex.value = index,
        ),
      ),
      body: Obx(()=> NavController.screens[NavController.selectedIndex.value]),
    );
  }
}

class NavigatorController extends GetxController{
  final selectedIndex = 0.obs;

  final screens = [HomeScreen(), StoreScreen(), FavouriteScreen() , SettingsScreen()] ;
}
