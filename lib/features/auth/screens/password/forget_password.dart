import 'package:ecommerce_app/features/auth/screens/password/reset_password.dart';
import 'package:ecommerce_app/utils/validators/validator.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:get/get.dart';
import '../../../../../utils/consts/sizes.dart';
import '../../../../../utils/consts/texts.dart';
import '../../controllers/forget_password/forget_password_controller.dart';
class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key,});

  @override
  Widget build(BuildContext context) { 
    final controller = Get.put(ForgetPasswordController());
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(KSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(KTexts.kForgetPassword , style: Theme.of(context).textTheme.headlineMedium,),
              const SizedBox(height: KSizes.spaceBtwItems,),

              Text(KTexts.kForgetPasswordSubTitle, style: Theme.of(context).textTheme.bodySmall,),
              const SizedBox(height: KSizes.spaceBtwSections,),

              Form(
                key: controller.forgetPasswordFormKey,
                child: TextFormField(
                  controller: controller.email,
                  validator: KValidator.validateEmail,
                  decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.direct_right_copy),
                      labelText: KTexts.email
                  ),
                ),
              ),
              const SizedBox(height: KSizes.spaceBtwSections,),
              
              SizedBox(width: double.infinity , child: ElevatedButton(onPressed: () => controller.sendPasswordResetEmail(), child: Text("Submit" , )))
            ],
          ),
        ),
      ),
    );
  }
}
