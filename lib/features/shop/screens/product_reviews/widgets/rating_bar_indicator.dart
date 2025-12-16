import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../../../../utils/consts/colors.dart';
class kRatingBarIndicator extends StatelessWidget {
  const kRatingBarIndicator({
    super.key, required this.rating,
  });

  final double rating ;

  @override
  Widget build(BuildContext context) {
    return RatingBarIndicator(
      rating: rating,
      itemSize: 22,
      itemBuilder: (_, __) => Icon(Icons.star, color: KColors.primaryColor,) ,
    );
  }
}