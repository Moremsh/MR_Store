import 'package:ecommerce_app/data/repositories/auth/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../../features/auth/controllers/login/login_controller.dart';
import '../../../utils/consts/colors.dart';
import '../../../utils/consts/image_strings.dart';
import '../../../utils/consts/sizes.dart';
import '../../../utils/helpers/helpers_function.dart';

class kSocialIcons extends StatelessWidget {
  const kSocialIcons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    final controller = Get.put(LoginController());
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
            decoration: BoxDecoration(border: Border.all(color: dark ? KColors.darkerGrey : KColors.darkerGrey.withOpacity(0.5)) , borderRadius: BorderRadius.circular(100)),
            child: IconButton(
              onPressed: (){},
              icon: Image(
                  width: KSizes.iconMd,
                  image: AssetImage(KImageStrings.kFacebookLogo)
              ),
            )
        ),
        const SizedBox(width: KSizes.spaceBtwItems,),
        Container(
            decoration: BoxDecoration(border: Border.all(color: dark ? KColors.darkerGrey : KColors.darkerGrey.withOpacity(0.5)) , borderRadius: BorderRadius.circular(100)),
            child: IconButton(
              onPressed: ()=> controller.googleSignIn(),
              icon: Image(
                  width: KSizes.iconMd,
                  image: AssetImage(KImageStrings.kGoogleLogo)
              ),
            )
        ),
      ],
    );
  }
}