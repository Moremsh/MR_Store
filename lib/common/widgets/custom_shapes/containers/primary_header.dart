import 'package:flutter/material.dart';

import '../../../../utils/consts/colors.dart';
import '../curved_edges/curved_edge_widget.dart';
import 'circle_container.dart';
class KPrimaryHeaderContainer extends StatelessWidget {
  const KPrimaryHeaderContainer({
    super.key, required this.child,
  });
  final Widget child ;

  @override
  Widget build(BuildContext context) {
    return kCurvedEdgedWidget(child: Container(
      color: KColors.primaryColor,
      padding: EdgeInsets.all(0),
      child: Stack(
        children: [
          Positioned(top: -150 , right: -200, child: kCircleContainer(backGroundColor: Colors.white.withOpacity(0.1),),),
          Positioned(
            top: 150,
            right: -300,
            child: kCircleContainer(backGroundColor: Colors.white.withOpacity(0.1),),
          ),
          child
        ],
      ),
    ),);
  }
}

