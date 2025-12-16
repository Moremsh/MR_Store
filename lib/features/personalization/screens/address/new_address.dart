import 'package:ecommerce_app/common/appbar/appbar.dart';
import 'package:ecommerce_app/features/personalization/screens/address/adress.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:get/get.dart';
class AddNewAddressScreen extends StatelessWidget {
  const AddNewAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KAppBar(title: Text("Add New Address"), showBackArrow: true,),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(KSizes.defaultSpace),
          child: Form(
            child: Column(
              children: [
                TextFormField(decoration: InputDecoration(prefixIcon: Icon(Iconsax.user_copy), labelText: "Name"),),
                const SizedBox(height: KSizes.spaceBtwFields,),
                TextFormField(decoration: InputDecoration(prefixIcon: Icon(Iconsax.call_copy), labelText: "Phone Number"),),
                const SizedBox(height: KSizes.spaceBtwFields,),
                
                Row(
                  children: [
                    Expanded(child: TextFormField(decoration: InputDecoration(labelText: 'Street' , prefixIcon: Icon(Iconsax.building_3_copy)),)),
                    const SizedBox(width: KSizes.md,),
                    Expanded(child: TextFormField(decoration: InputDecoration(labelText: 'Postal Code' , prefixIcon: Icon(Iconsax.code_copy)),)),
                  ],
                ),
                const SizedBox(height: KSizes.spaceBtwFields,),
                
                Row(
                  children: [
                    Expanded(child: TextFormField(decoration: InputDecoration(labelText: 'City' , prefixIcon: Icon(Iconsax.building_copy)),)),
                    const SizedBox(width: KSizes.md,),
                    Expanded(child: TextFormField(decoration: InputDecoration(labelText: 'State' , prefixIcon: Icon(Iconsax.activity_copy)),)),
                  ],
                ),
                const SizedBox(height: KSizes.spaceBtwFields,),

                TextFormField(decoration: InputDecoration(prefixIcon: Icon(Iconsax.global_copy), labelText: "Country"),),
                const SizedBox(height: KSizes.spaceBtwItems,),
                
                SizedBox(width: double.infinity ,child: ElevatedButton(onPressed: ()=> Get.to(()=> UserAddressScreen()), child: Text("Save")))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
