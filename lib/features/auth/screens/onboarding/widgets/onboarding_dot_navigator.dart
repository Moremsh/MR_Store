import 'package:flutter/material.dart';
import '../../../../../../utils/consts/colors.dart';
import '../../../../../../utils/consts/sizes.dart';
import '../../../../../../utils/devices/device_utils.dart';
import '../../../../../../utils/helpers/helpers_function.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../controllers/onboarding/onboarding_controller.dart';
class OnBoardingDotNavigator extends StatelessWidget {
  const OnBoardingDotNavigator({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance ;
    bool dark = KHelperFunctions.isDarkMode(context) ;
    return Positioned(
      bottom: kDeviceUtils.getBottomNavbarHeight(context) + 35,
      left: KSizes.defaultSpace ,
      child: SmoothPageIndicator(
        onDotClicked: controller.dotNavigatorClick,
        controller: controller.pageController,
        count: 3,
        effect: ExpandingDotsEffect(
          activeDotColor: dark ? KColors.light : KColors.dark ,
          dotHeight: 8 ,
        ),
      ),
    );
  }
}