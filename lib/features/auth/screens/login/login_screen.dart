import 'package:ecommerce_app/features/auth/screens/login/widgets/LoginHeader.dart';
import 'package:ecommerce_app/features/auth/screens/login/widgets/form_widget_withbtns.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';

import '../../../../../common/widgets/login_signup/form_dividor.dart';
import '../../../../../common/widgets/login_signup/social_icons.dart';
import '../../../../../utils/devices/device_utils.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool dark = KHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: kDeviceUtils.getAppBarHeight()  ,
            right: KSizes.defaultSpace,
            left: KSizes.defaultSpace
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LoginHeader(dark: dark),
              const SizedBox(height: KSizes.spaceBtwSections,),
              FormWidgetWithBtns(),
              Column(
                children: [
                  kFormDividor(dark: dark),
                  const SizedBox(height: KSizes.spaceBtwSections,),
                  kSocialIcons(),
                ],
              )

            ],
          ),
        ),
        ),
      );
  }
}







