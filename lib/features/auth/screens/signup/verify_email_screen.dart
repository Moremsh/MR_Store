import 'package:ecommerce_app/data/repositories/auth/auth_repository.dart';
import 'package:ecommerce_app/features/auth/controllers/signup/verify_email_cotroller.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:ecommerce_app/utils/consts/texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../utils/consts/image_strings.dart';
import '../../../../../utils/devices/device_utils.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key , required this.email});
  final String? email;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VerifyEmailController());
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: ()=> AuthRepository.instance.logout(), icon: Icon(Icons.clear))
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

              Text(KTexts.confirmEmail , style: Theme.of(context).textTheme.headlineMedium,textAlign: TextAlign.center,),
              const SizedBox(height: KSizes.spaceBtwItems,),

              Text( email! , style: Theme.of(context).textTheme.labelLarge,textAlign: TextAlign.center,),
              const SizedBox(height: KSizes.spaceBtwItems,),

              Text(KTexts.confirmEmailSubTitle , style: Theme.of(context).textTheme.labelMedium,textAlign: TextAlign.center,),
              const SizedBox(height: KSizes.spaceBtwSections,),

              SizedBox(width: double.infinity, child: ElevatedButton(
                onPressed: () => Get.to(()=> controller.checkEmailVerification()), child: Text(KTexts.kContinue)
                )
              ),

              const SizedBox(height: KSizes.spaceBtwItems,),
              SizedBox(width: double.infinity, child: TextButton(onPressed: ()=> controller.sendEmailVerification(), child: Text(KTexts.resendEmail))),


            ],
          ),
        ),
      ),
    );
  }
}
