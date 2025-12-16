import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../../../utils/consts/sizes.dart';
class kRatingAndShareIcon extends StatelessWidget {
  const kRatingAndShareIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Star Icon & Ratings
        Row(
          children: [
            const Icon(Iconsax.star , color: Colors.amber, size: 24,),
            const SizedBox(width: KSizes.spaceBtwItems/2,),
            Text.rich(
                TextSpan(
                    children: [
                      TextSpan(text: '5.0 ' ,style: Theme.of(context).textTheme.bodyLarge),
                      TextSpan(text: '(243)')
                    ]
                )
            )
          ],
        ),

        // Share Icon
        IconButton(onPressed: (){}, icon: Icon(Icons.share)),

      ],
    );
  }
}