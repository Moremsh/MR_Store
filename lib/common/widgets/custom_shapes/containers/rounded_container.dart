import 'package:ecommerce_app/utils/consts/colors.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';

class KRoundedContainer extends StatelessWidget {
  const KRoundedContainer({
    super.key,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.radius = KSizes.borderRadiusLr,
    this.backgroundColor = Colors.white,
    this.borderColor = KColors.primaryBorder ,
    this.showBorder = false ,
    this.child
  });

  final double? width , height ;
  final EdgeInsetsGeometry? padding ;
  final EdgeInsetsGeometry? margin ;
  final double radius ;
  final Color backgroundColor ;
  final Color borderColor ;
  final bool showBorder ;
  final Widget? child ;


  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundColor ,
        borderRadius: BorderRadius.circular(radius),
        border: showBorder ? Border.all(color: borderColor ) : null
      ),
      child: child,
    );
  }
}
