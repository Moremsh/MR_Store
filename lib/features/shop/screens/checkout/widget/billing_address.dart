import 'package:ecommerce_app/common/widgets/texts/text_header.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
class KBillingAddress extends StatelessWidget {
  const KBillingAddress({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        KTextHeader(title: "Shipping Address" ,showBtn: true,titleBtn: 'Change', ),
        const SizedBox(height: KSizes.spaceBtwItems,),
        Text("Muhammed Remsh" , style: Theme.of(context).textTheme.bodyMedium,),
        const SizedBox(height: KSizes.spaceBtwItems,),

        Row(
          children: [
            Icon(Icons.phone_outlined),
            const SizedBox(width: KSizes.spaceBtwItems/2,),
            Text('+201028058469',style: Theme.of(context).textTheme.bodyMedium,)
          ],
        ),
        const SizedBox(height: KSizes.spaceBtwItems,),
        Row(
          children: [
            Icon(Icons.contact_mail_outlined),
            const SizedBox(width: KSizes.spaceBtwItems/2,),
            Text('21 Faisal Street , Haram , Giza ',style: Theme.of(context).textTheme.bodyMedium,maxLines: 1, overflow: TextOverflow.ellipsis,)
          ],
        )
      ],
    );
  }
}
