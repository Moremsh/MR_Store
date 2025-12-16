import 'package:flutter/material.dart';

import '../../../../../utils/consts/colors.dart';
class kRatingProgressIndicator extends StatelessWidget {
  const kRatingProgressIndicator({
    super.key,
    required this.value, required this.text,
  });

  final double value ;
  final String text ;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 1 , child: Text(text)),
        Expanded(
            flex: 11,
            child: LinearProgressIndicator(
              value: value,
              minHeight: 7,
              borderRadius: BorderRadius.circular(7),
              backgroundColor: Colors.grey,
              valueColor: const AlwaysStoppedAnimation(KColors.primaryColor),
            )
        )
      ],
    );
  }
}