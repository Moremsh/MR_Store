import 'package:flutter/material.dart';

import '../../../utils/consts/colors.dart';
import '../../../utils/consts/texts.dart';
class kFormDividor extends StatelessWidget {
  const kFormDividor({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(child: Divider(color: dark ? KColors.darkGrey : KColors.grey , thickness: 0.5 , indent: 60, endIndent: 5,)),
        Text(KTexts.kOrSignUpWith , style: Theme.of(context).textTheme.labelMedium),
        Flexible(child: Divider(color: dark ? KColors.darkGrey : KColors.grey , thickness: 0.5 , indent: 5, endIndent: 60,)),
      ],
    );
  }
}