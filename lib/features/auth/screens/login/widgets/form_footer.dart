import 'package:flutter/material.dart';

import '../../../../../../utils/consts/colors.dart';
import '../../../../../../utils/consts/image_strings.dart';
import '../../../../../../utils/consts/sizes.dart';
import '../../../../../../utils/consts/texts.dart';
class FormFooter extends StatelessWidget {
  const FormFooter({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(child: Divider(color: dark ? KColors.darkGrey : KColors.grey , thickness: 0.5 , indent: 60, endIndent: 5,)),
            Text(KTexts.kOrSignUpWith , style: Theme.of(context).textTheme.labelMedium),
            Flexible(child: Divider(color: dark ? KColors.darkGrey : KColors.grey , thickness: 0.5 , indent: 5, endIndent: 60,)),
          ],
        ),
        const SizedBox(height: KSizes.spaceBtwSections,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
                decoration: BoxDecoration(border: Border.all(color: KColors.grey) , borderRadius: BorderRadius.circular(100)),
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
                decoration: BoxDecoration(border: Border.all(color: KColors.grey) , borderRadius: BorderRadius.circular(100)),
                child: IconButton(
                  onPressed: (){},
                  icon: Image(
                      width: KSizes.iconMd,
                      image: AssetImage(KImageStrings.kGoogleLogo)
                  ),
                )
            ),
          ],
        ),
      ],
    );
  }
}