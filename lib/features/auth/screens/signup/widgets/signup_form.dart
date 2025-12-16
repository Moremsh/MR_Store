import 'package:ecommerce_app/features/auth/screens/signup/widgets/terms_and_policies.dart';
import 'package:ecommerce_app/utils/validators/validator.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:get/get.dart';
import '../../../../../../utils/consts/sizes.dart';
import '../../../../../../utils/consts/texts.dart';
import '../../../../../utils/helpers/helpers_function.dart';
import '../../../controllers/signup/signup_controller.dart';
import '../verify_email_screen.dart';

class kSignUpForm extends StatelessWidget {
  const kSignUpForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    final controller = Get.put(SignupController());
    return Form(
      key: controller.signUpFormKey,
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller.firstName,
                    validator: (value) => KValidator.validateEmptyText("First Name", value),
                    expands: false ,
                    decoration: const InputDecoration(labelText: KTexts.firstname , prefixIcon: Icon(Iconsax.user_copy)),
                  ),
                ),
                const SizedBox(width: KSizes.spaceBtwFields,),
                Expanded(
                  child: TextFormField(
                    controller: controller.lastName,
                    validator: (value) => KValidator.validateEmptyText("Last Name", value),
                    expands: false ,
                    decoration: const InputDecoration(labelText: KTexts.lastname , prefixIcon: Icon(Iconsax.user_copy)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: KSizes.spaceBtwFields,),
            TextFormField(
              controller: controller.username,
              validator: (value) => KValidator.validateEmptyText("Username", value),
              expands: false ,
              decoration: const InputDecoration(labelText: KTexts.username , prefixIcon: Icon(Iconsax.user_edit_copy)),
            ),
            const SizedBox(height: KSizes.spaceBtwFields,),
            TextFormField(
              controller: controller.email,
              validator: (value) => KValidator.validateEmail(value),
              expands: false ,
              decoration: const InputDecoration(labelText: KTexts.email , prefixIcon: Icon(Iconsax.message_2_copy)),
            ),
            const SizedBox(height: KSizes.spaceBtwFields,),
            TextFormField(
              controller: controller.phone,
              validator: (value) => KValidator.validatePhoneNumber(value),
              expands: false ,
              decoration: const InputDecoration(labelText: KTexts.phone, prefixIcon: Icon(Iconsax.call_copy)),
            ),
            const SizedBox(height: KSizes.spaceBtwFields,),

            Obx( ()=> TextFormField(
                controller: controller.password,
                validator: (value) => KValidator.validatePassword(value),
                expands: false ,
                obscureText: controller.hidePass.value,
                decoration: InputDecoration(
                    labelText: KTexts.password ,
                    prefixIcon: const Icon(Iconsax.password_check_copy) ,
                    suffixIcon: IconButton(onPressed: () => controller.hidePass.value = !controller.hidePass.value, icon: controller.hidePass.value ? const Icon(Iconsax.eye_slash_copy) : const Icon(Iconsax.eye_copy))),
              ),
            ),
            const SizedBox(height: KSizes.spaceBtwItems,),

            // Terms and Policies
            kTermsAndPolicies(dark: dark),
            const SizedBox(height: KSizes.spaceBtwItems,),

            // Signup Btn
            SizedBox(
                width: double.infinity ,
                child: ElevatedButton(
                  onPressed: () => controller.signup(),
                  child: Text(KTexts.kSignup) ,
                )),

          ],
        )
    );
  }
}