import 'package:ecommerce_app/utils/validators/validator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../../../../../utils/consts/sizes.dart';
import '../../../../../../utils/consts/texts.dart';
import '../../../../shop/screens/home/widgets/bottom_navbar.dart';
import '../../../controllers/login/login_controller.dart';
import '../../password/forget_password.dart';
import '../../signup/signup_screen.dart';

class FormWidgetWithBtns extends StatelessWidget {
  const FormWidgetWithBtns({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Column(
      children: [
        Form(
          key: controller.loginFormKey,
          child: Column(
            children: [
              TextFormField(
                controller: controller.email,
                validator: (value) => KValidator.validateEmail(value),
                decoration: InputDecoration(
                    prefixIcon: Icon(Iconsax.direct_right_copy),
                    labelText: KTexts.email
                ),
              ),
              const SizedBox(height: KSizes.spaceBtwFields,),
              Obx( ()=> TextFormField(
                  controller: controller.password,
                  obscureText: controller.hidePass.value,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Iconsax.password_check_copy),
                    suffixIcon: IconButton(
                        onPressed: ()=> controller.hidePass.value = !controller.hidePass.value,
                        icon: Icon(controller.hidePass.value ? Iconsax.eye_slash_copy : Iconsax.eye_copy)
                    ),
                    labelText: KTexts.password,
                  ),
                ),
              ),
              Row(
                children: [
                  Obx( ()=> Checkbox(value: controller.rememberMe.value, onChanged: (value) => controller.rememberMe.value = !controller.rememberMe.value)),
                  Text(KTexts.kRememberMe ,style: Theme.of(context).textTheme.labelSmall,),
                  Spacer(),
                  TextButton(onPressed: (){Get.to(()=> ForgetPasswordScreen());}, child: Text(KTexts.kForgetPassword))
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: KSizes.spaceBtwSections,),
        SizedBox(width: double.infinity, child: ElevatedButton(onPressed: ()=> controller.signInWithEmailAndPassword(), child: Text(KTexts.kSignIn)),),
        const SizedBox(height: KSizes.spaceBtwItems,),
        SizedBox(width: double.infinity, child: OutlinedButton(onPressed: (){Get.to(()=> SignupScreen());}, child: Text(KTexts.kCreateAccount)),),
        const SizedBox(height: KSizes.spaceBtwSections,),
      ],
    );
  }
}