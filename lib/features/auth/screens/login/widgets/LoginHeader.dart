import 'package:flutter/material.dart';

import '../../../../../../utils/consts/image_strings.dart';
import '../../../../../../utils/consts/sizes.dart';
import '../../../../../../utils/consts/texts.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(
          image: AssetImage(dark ? KImageStrings.kDarkLogo : KImageStrings.kLightLogo),
          height: 100,
          width: 100,
        ),
        Text(KTexts.kLoginTitle , style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: KSizes.sm),
        Text(KTexts.kLoginSubTitle , style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: KSizes.spaceBtwSections),
      ],
    );
  }
}