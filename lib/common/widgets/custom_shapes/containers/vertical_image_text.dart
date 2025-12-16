import 'package:flutter/material.dart';

import '../../../../utils/consts/colors.dart';
import '../../../../utils/consts/sizes.dart';
import '../../../../utils/helpers/helpers_function.dart';
class kVerticalImageText extends StatelessWidget {
  const kVerticalImageText({
    super.key, required this.title, required this.image, this.onTap , this.backgroundColor = KColors.white, this.textColor = KColors.white,
  });

  final String title , image ;
  final VoidCallback? onTap ;
  final Color backgroundColor , textColor ;


  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: KSizes.spaceBtwItems),
        child: Column(
          children: [
            Container(
              height: 56,
              width: 56,
              padding: EdgeInsets.all(KSizes.sm),
              decoration: BoxDecoration(
                color: dark ? KColors.dark : KColors.light ,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Center(child: Image(image: AssetImage(image), fit: BoxFit.cover, color: dark ? KColors.light : KColors.dark,)),
            ),
            const SizedBox(height: KSizes.sm/2,),
            SizedBox(width: 55 ,child: Text(title, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.labelMedium!.copyWith(color: dark ? KColors.dark : KColors.light),))
          ],
        ),
      ),
    );
  }
}