import 'package:ecommerce_app/common/appbar/appbar.dart';
import 'package:ecommerce_app/features/shop/screens/product_reviews/widgets/overall_product_rating.dart';
import 'package:ecommerce_app/features/shop/screens/product_reviews/widgets/rating_bar_indicator.dart';
import 'package:ecommerce_app/features/shop/screens/product_reviews/widgets/user_review_card.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';

class ProductReviewScreen extends StatelessWidget {
  const ProductReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KAppBar(title: Text("Reviews & Ratings"),showBackArrow: true,),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(KSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Ratings and Reviews are verified and are from people whi use the same type of device that you use."),
              const SizedBox(height: KSizes.spaceBtwItems,),

              kOverAllProductRating(),

              // Star Rating
              kRatingBarIndicator(rating: 4.5,),
              Text('12,131', style: Theme.of(context).textTheme.bodySmall,),
              const SizedBox(height: KSizes.spaceBtwItems,),

              // User Review List
              UserReviewCard(),
            ],
          ),
        ),
      ),
    );
  }
}



