import 'package:flutter/material.dart';

import '../../../../../../utils/consts/sizes.dart';
import '../../../../../../utils/devices/device_utils.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({
    super.key, required this.image, required this.title, required this.body,
  });

  final String image , title ,  body ;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(KSizes.defaultSpace),
      child: Column(
        children: [
          Image(
            image: AssetImage(image),
            height: kDeviceUtils.getScreenHeight(context)*.6,
            width: kDeviceUtils.getScreenWidth(context)*.8,
          ),
          const SizedBox(
            height: KSizes.spaceBtwItems,
          ),
          Text(
            title ,
            style: Theme.of(context).textTheme.headlineMedium ,
            textAlign: TextAlign.center,
          ),
          const SizedBox(
            height: KSizes.spaceBtwItems,
          ),
          Text(
            body ,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
