import 'package:ecommerce_app/features/auth/controllers/forget_password/forget_password_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../utils/consts/image_strings.dart';
import '../../../../../utils/consts/sizes.dart';
import '../../../../../utils/consts/texts.dart';
import '../../../../../utils/devices/device_utils.dart';
import '../login/login_screen.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key, required this.email});
  final String email ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: (){Get.offAll(LoginScreen());}, icon: Icon(Icons.clear))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: kDeviceUtils.getAppBarHeight() ,
            left: KSizes.defaultSpace ,
            right: KSizes.defaultSpace ,
            bottom: KSizes.defaultSpace ,
          ),
          child: Column(
            children: [
              Image(width: kDeviceUtils.getScreenWidth(context)*0.25 , image: AssetImage(KImageStrings.deliveredEmailIllustration)),
              const SizedBox(height: KSizes.spaceBtwSections,),

              Text(KTexts.kResetPassword , style: Theme.of(context).textTheme.headlineMedium,textAlign: TextAlign.center,),
              const SizedBox(height: KSizes.spaceBtwItems,),

              Text(email , style: Theme.of(context).textTheme.labelMedium,textAlign: TextAlign.center,),
              const SizedBox(height: KSizes.spaceBtwSections,),

              SizedBox(width: double.infinity , child: ElevatedButton(onPressed: ()=> Get.offAll(LoginScreen()), child: Text("Done" , ))),

              const SizedBox(height: KSizes.spaceBtwItems,),
              SizedBox(width: double.infinity, child: TextButton(onPressed: ()=> ForgetPasswordController.instance.resendPasswordResetEmail(email), child: Text(KTexts.resendEmail))),


            ],
          ),
        ),
      ),
    );
  }
}
