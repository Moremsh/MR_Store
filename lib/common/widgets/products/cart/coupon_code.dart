import 'package:flutter/material.dart';

import '../../../../utils/consts/colors.dart';
import '../../../../utils/consts/sizes.dart';
import '../../../../utils/helpers/helpers_function.dart';
import '../../custom_shapes/containers/rounded_container.dart';
class KCouponCode extends StatelessWidget {
  const KCouponCode({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return KRoundedContainer(
      showBorder: true,
      padding: EdgeInsetsGeometry.only(top: KSizes.sm , bottom: KSizes.sm , right: KSizes.sm, left: KSizes.md),
      backgroundColor: dark ? KColors.dark : KColors.light,
      child: Row(
        children: [
          Flexible(
            child: TextFormField(
              decoration: InputDecoration(
                hint: Text('Have a promo code ?'),
                border: InputBorder.none,
                disabledBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                errorBorder: InputBorder.none,
              ),
            ),
          ),

          ElevatedButton(
              onPressed: (){},
              style: ElevatedButton.styleFrom(
                  foregroundColor: dark ? Colors.white.withOpacity(0.5) : KColors.dark.withOpacity(0.4),
                  backgroundColor: Colors.grey.withOpacity(0.2),
                  side: BorderSide(color: KColors.grey.withOpacity(0.1))
              ),
              child: Text('Apply')
          )
        ],
      ),
    );
  }
}