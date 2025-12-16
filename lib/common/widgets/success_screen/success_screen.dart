import 'package:flutter/material.dart';

import '../../../utils/consts/sizes.dart';
import '../../../utils/consts/texts.dart';
import '../../../utils/devices/device_utils.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key, required this.title, required this.subtitle, required this.image, required this.onPressed});
  final String title , subtitle , image ;
  final VoidCallback? onPressed ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(KSizes.defaultSpace),
          child: Column(
            children: [
              Image(width: kDeviceUtils.getScreenWidth(context)*0.55, image: AssetImage(image)),
              Text( title, style: Theme.of(context).textTheme.headlineSmall,textAlign: TextAlign.center,),
              const SizedBox(height: KSizes.spaceBtwItems,),
              Text( subtitle, style: Theme.of(context).textTheme.labelMedium,textAlign: TextAlign.center,),
              const SizedBox(height: KSizes.spaceBtwSections,),
              SizedBox(width: double.infinity, child: ElevatedButton(onPressed: onPressed, child: Text(KTexts.kContinue))),
            ],
          ),
        ),
      ),
    );
  }
}
