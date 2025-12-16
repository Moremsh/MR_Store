import 'package:ecommerce_app/common/widgets/login_signup/social_icons.dart';
import 'package:ecommerce_app/features/auth/screens/signup/verify_email_screen.dart';
import 'package:ecommerce_app/features/auth/screens/signup/widgets/signup_form.dart';
import 'package:ecommerce_app/features/auth/screens/signup/widgets/terms_and_policies.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:ecommerce_app/utils/consts/texts.dart';
import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../common/widgets/login_signup/form_dividor.dart';
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool dark = KHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(KSizes.defaultSpace),
          child: Column(
            children: [
              Text(KTexts.kSignUpSubTitle , style: Theme.of(context).textTheme.headlineMedium,),
              const SizedBox(height: KSizes.spaceBtwSections,),
              kSignUpForm(),
              const SizedBox(height: KSizes.spaceBtwSections,),
              kFormDividor(dark: dark),
              const SizedBox(height: KSizes.spaceBtwSections,),
              kSocialIcons()
            ],
          ),
        ),
      ),
    );
  }
}



