import 'package:flutter/material.dart';

import '../../../../../../utils/consts/sizes.dart';
import '../../../../../../utils/devices/device_utils.dart';
import '../../../controllers/onboarding/onboarding_controller.dart';

class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(top: kDeviceUtils.getAppBarHeight() ,
        right: KSizes.defaultSpace ,
        child: TextButton(onPressed: ()=> OnBoardingController.instance.skipPage(), child: const Text("Skip" ,)));
  }
}