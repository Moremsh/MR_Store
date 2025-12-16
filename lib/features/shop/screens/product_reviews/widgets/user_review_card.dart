import 'package:ecommerce_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce_app/features/shop/screens/product_reviews/widgets/rating_bar_indicator.dart';
import 'package:ecommerce_app/utils/consts/colors.dart';
import 'package:ecommerce_app/utils/consts/image_strings.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';
class UserReviewCard extends StatelessWidget {
  const UserReviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return Column(
      children: [

        // User Header
        Row(
          children: [
            CircleAvatar(backgroundImage: AssetImage(KImageStrings.kProfileImage),),
            const SizedBox(width: KSizes.spaceBtwItems,),
            Text("Mo Remsh",style: Theme.of(context).textTheme.titleMedium,),
            Spacer(),
            IconButton(onPressed: (){}, icon: Icon(Icons.more_vert)),
          ],
        ),
        const SizedBox(height: KSizes.spaceBtwItems,),
        // User Rating
        Row(
          children: [
            kRatingBarIndicator(rating: 4,),
            const SizedBox(width: KSizes.spaceBtwItems,),
            Text("23 May , 2025"),
          ],
        ),
        const SizedBox(height: KSizes.spaceBtwItems,),

        // User Rating Text
        const ReadMoreText(
          'This is a description for Blue Nike Sleeve less vest. There are more things that can be added but i am just practicing and nothing else . ',
          trimLines: 2 ,
          trimMode: TrimMode.Line,
          moreStyle: TextStyle(fontSize: 14 , fontWeight: FontWeight.w700),
          lessStyle: TextStyle(fontSize: 14 , fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: KSizes.spaceBtwItems,),

        // Store Review
        KRoundedContainer(
          backgroundColor: dark ? KColors.darkerGrey : KColors.grey,
          child: Padding(
            padding: const EdgeInsetsGeometry.all(KSizes.md),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("MR Store",style: Theme.of(context).textTheme.titleMedium,),
                    Text("2 Nov , 2025",style: Theme.of(context).textTheme.bodyMedium,),
                  ],
                ),
                const SizedBox(height: KSizes.spaceBtwItems,),
                const ReadMoreText(
                  'This is a description for Blue Nike Sleeve less vest. There are more things that can be added but i am just practicing and nothing else . ',
                  trimLines: 2 ,
                  trimMode: TrimMode.Line,
                  moreStyle: TextStyle(fontSize: 14 , fontWeight: FontWeight.w700),
                  lessStyle: TextStyle(fontSize: 14 , fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: KSizes.spaceBtwSections,)
      ],
    );
  }
}
