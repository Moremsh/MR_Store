import 'package:ecommerce_app/common/appbar/appbar.dart';
import 'package:ecommerce_app/features/personalization/controllers/updateUser_controller.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:ecommerce_app/utils/consts/texts.dart';
import 'package:ecommerce_app/utils/validators/validator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class ChangeNameScreen extends StatelessWidget {
  const ChangeNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UpdateUserController());
    return Scaffold(
      appBar: KAppBar(
        showBackArrow: true,
        title: Text('Change Name' , style: Theme.of(context).textTheme.headlineSmall,),
      ),
      body: Padding(
        padding: const EdgeInsets.all(KSizes.defaultSpace),
        child: Column(
          children: [
            Form(
              key: controller.updateFormKey,
              child: Column(
                children: [
                  Text('Use real name for easy verification. This name will appear on several pages...'),
                  const SizedBox(height: KSizes.spaceBtwSections,),
                  TextFormField(
                    validator: (value) => KValidator.validateEmptyText('First name', value),
                    controller: controller.firstName,
                    expands: false,
                    decoration: const InputDecoration(labelText: KTexts.firstname , prefixIcon: Icon(Iconsax.user_copy)),
                  ),
                  const SizedBox(height: KSizes.spaceBtwFields,),
                  TextFormField(
                    validator: (value) => KValidator.validateEmptyText('Last name', value),
                    controller: controller.lastName,
                    expands: false,
                    decoration: const InputDecoration(labelText: KTexts.lastname , prefixIcon: Icon(Iconsax.user_copy)),
                  ),
                  const SizedBox(height: KSizes.spaceBtwSections,),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(onPressed: ()=> controller.updateUserName(), child: const Text("Save")),
                  )
                ],
              )
            ),
          ],
        ),
      ),
    );
  }
}
