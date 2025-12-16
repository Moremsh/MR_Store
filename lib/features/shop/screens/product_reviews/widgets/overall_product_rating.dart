import 'package:ecommerce_app/features/shop/screens/product_reviews/widgets/progress_indicator.dart';
import 'package:flutter/material.dart';
class kOverAllProductRating extends StatelessWidget {
  const kOverAllProductRating({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 3 ,child: Text("4.8" ,style: Theme.of(context).textTheme.displayLarge,)),
        Expanded(
          flex: 5,
          child: Column(
            children: [
              kRatingProgressIndicator(value: 0.8, text: '5',),
              kRatingProgressIndicator(value: 0.7, text: '4',),
              kRatingProgressIndicator(value: 0.6, text: '3',),
              kRatingProgressIndicator(value: 0.4, text: '2',),
              kRatingProgressIndicator(value: 0.3, text: '1',),
            ],
          ),
        )
      ],
    );
  }
}