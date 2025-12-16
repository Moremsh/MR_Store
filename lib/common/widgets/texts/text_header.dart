import 'package:flutter/material.dart';

import '../../../utils/consts/colors.dart';
import '../../../utils/helpers/helpers_function.dart';

class KTextHeader extends StatelessWidget {
  const KTextHeader({
    super.key,
    required this.title,
    this.titleBtn = "View all",
    this.onPressed,
    this.showBtn = false,
    this.textColor,
    this.padding = const EdgeInsets.symmetric(horizontal: 0 ),
  });

  final Color? textColor ;
  final EdgeInsetsGeometry padding ;
  final String title , titleBtn ;
  final VoidCallback? onPressed ;
  final bool showBtn ;


  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return Padding(
      padding: padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge!.apply(color: dark ? KColors.light : KColors.dark ,overflow: TextOverflow.ellipsis),),
          if(showBtn) TextButton(onPressed: onPressed, child: Text(titleBtn , style: Theme.of(context).textTheme.labelMedium,))
        ],
      ),
    );
  }
}