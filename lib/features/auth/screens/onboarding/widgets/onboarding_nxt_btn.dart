import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:ecommerce_app/utils/devices/device_utils.dart';
import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';

import '../../../../../../utils/consts/colors.dart';
import '../../../controllers/onboarding/onboarding_controller.dart';

class OnBoardingNxtBtn extends StatelessWidget {
  const OnBoardingNxtBtn({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    bool dark = KHelperFunctions.isDarkMode(context);
    return Positioned(
      bottom: kDeviceUtils.getBottomNavbarHeight(context) + 12,
      right: KSizes.defaultSpace,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            shape: CircleBorder(),
            backgroundColor: dark ? KColors.primaryColor : Colors.black,
            side: dark ? BorderSide(color: KColors.primaryColor):  BorderSide(color: Colors.black)
        ),
        onPressed: ()=> OnBoardingController.instance.nextPage(),
        child: Icon(Icons.arrow_forward_rounded),
      ),
    );
  }
}