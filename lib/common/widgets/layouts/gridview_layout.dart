import 'package:flutter/material.dart';

import '../../../utils/consts/sizes.dart';
class KGridViewLayout extends StatelessWidget {
  const KGridViewLayout({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.mainAxisExtent = 280 ,
  });

  final int itemCount ;
  final Widget? Function(BuildContext ,int )itemBuilder ;
  final double mainAxisExtent ;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: itemCount,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2 ,
            mainAxisExtent: mainAxisExtent ,
            mainAxisSpacing: KSizes.gridViewSpacing ,
            crossAxisSpacing: KSizes.gridViewSpacing
        ),
        itemBuilder: itemBuilder,
    );
  }
}