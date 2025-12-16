import 'package:ecommerce_app/common/appbar/appbar.dart';
import 'package:ecommerce_app/features/personalization/screens/address/new_address.dart';
import 'package:ecommerce_app/features/personalization/screens/address/widgets/single_address.dart';
import 'package:ecommerce_app/utils/consts/colors.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KAppBar(title: Text('Addresses'), showBackArrow: true),
      floatingActionButton: FloatingActionButton(
        backgroundColor: KColors.primaryColor,
        onPressed: () => Get.to(() => AddNewAddressScreen()),
        child: Icon(Iconsax.add_copy, color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(KSizes.defaultSpace),
          child: Column(
            children: [
              kSingleAddress(selectedAddress: false),
              kSingleAddress(selectedAddress: true),
            ]
          ),
        ),
      ),
    );
  }
}
