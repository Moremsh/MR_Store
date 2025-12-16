import 'package:flutter/material.dart';
class kCircleContainer extends StatelessWidget {
  const kCircleContainer({
    super.key, this.width = 400, this.height = 400 , this.child, this.backGroundColor = Colors.white,  this.radius = 400,  this.padding = 0, this.margin,
  });

  final double width ;
  final double height ;
  final double radius ;
  final double padding ;
  final Widget? child ;
  final Color backGroundColor ;
  final EdgeInsetsGeometry? margin ;


  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: backGroundColor,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: child,
    );
  }
}