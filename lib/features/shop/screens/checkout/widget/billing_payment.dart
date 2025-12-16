import 'package:ecommerce_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce_app/common/widgets/texts/text_header.dart';
import 'package:ecommerce_app/utils/consts/colors.dart';
import 'package:ecommerce_app/utils/consts/image_strings.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';
class KBillingPayment extends StatelessWidget {
  const KBillingPayment({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        KTextHeader(title: "Payment Method" , showBtn: true, titleBtn: "Change",onPressed: (){},),
        const SizedBox(height: KSizes.spaceBtwItems,),

        Row(
          children: [
            KRoundedContainer(
              width: 60,
              height: 35,
              backgroundColor: dark ? KColors.light : KColors.white,
              padding: EdgeInsets.all(KSizes.sm),
              child: Image(image: AssetImage(KImageStrings.paypal)),
            ),
            const SizedBox(width: KSizes.spaceBtwItems/2,),
            Text("Paypal" , style: Theme.of(context).textTheme.bodyLarge,)
          ],
        )
      ],
    );
  }
}
