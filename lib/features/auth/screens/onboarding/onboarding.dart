import 'package:ecommerce_app/features/auth/screens/onboarding/widgets/onboarding_dot_navigator.dart';
import 'package:ecommerce_app/features/auth/screens/onboarding/widgets/onboarding_nxt_btn.dart';
import 'package:ecommerce_app/features/auth/screens/onboarding/widgets/onboarding_page.dart';
import 'package:ecommerce_app/features/auth/screens/onboarding/widgets/onboarding_skip.dart';
import 'package:ecommerce_app/utils/consts/image_strings.dart';
import 'package:ecommerce_app/utils/consts/texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/onboarding/onboarding_controller.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              OnBoardingPage(
                image: KImageStrings.kOnBoardingImage1,
                title: KTexts.kOnBoardingTitle1 ,
                body: KTexts.kOnBoardingSubTitle1,
              ),
              OnBoardingPage(
                image: KImageStrings.kOnBoardingImage2,
                title: KTexts.kOnBoardingTitle2 ,
                body: KTexts.kOnBoardingSubTitle2,
              ),
              OnBoardingPage(
                image: KImageStrings.kOnBoardingImage3,
                title: KTexts.kOnBoardingTitle3 ,
                body: KTexts.kOnBoardingSubTitle3,
              ),
            ],
          ) ,
          OnBoardingSkip(),
          OnBoardingDotNavigator(),
          OnBoardingNxtBtn(),
        ],
      ),
    );
  }
}






