import 'package:ecommerce_app/utils/consts/enums.dart';
import 'package:flutter/material.dart';
class KBrandTitle extends StatelessWidget {
  const KBrandTitle({
    super.key,
    required this.title,
    this.color,
    this.maxLines = 1,
    this.fontSize = TextSizes.small,
    this.textAlign = TextAlign.center,
  });

  final String title ;
  final Color? color ;
  final int maxLines ;
  final TextSizes fontSize ;
  final TextAlign textAlign ;


  @override
  Widget build(BuildContext context) {
    return Text(
      title ,
      textAlign: textAlign,
      style: fontSize == TextSizes.small ? Theme.of(context).textTheme.labelMedium!.apply(color: color) :
      fontSize == TextSizes.medium ? Theme.of(context).textTheme.bodyMedium!.apply(color: color) :
      fontSize == TextSizes.large ? Theme.of(context).textTheme.titleLarge!.apply(color: color) :
      Theme.of(context).textTheme.bodyMedium!.apply(color: color),
      maxLines: maxLines ,
      overflow: TextOverflow.ellipsis,
    );
  }
}