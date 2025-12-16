import 'package:flutter/material.dart';
class KProductTitleText extends StatelessWidget {
  const KProductTitleText({
    super.key,
    required this.title,
    this.maxLines = 2,
    this.textAlign = TextAlign.left,
    this.smallSize = true,
  });

  final String title ;
  final int maxLines ;
  final TextAlign? textAlign ;
  final bool smallSize ;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: smallSize ? Theme.of(context).textTheme.bodyMedium : Theme.of(context).textTheme.titleSmall,
      overflow: TextOverflow.ellipsis,
      textAlign: textAlign,
      maxLines: maxLines,
    );
  }
}