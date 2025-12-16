import 'package:ecommerce_app/utils/consts/colors.dart';
import 'package:flutter/cupertino.dart';

class KShadowstyle{
  static final verticalCardShadow = BoxShadow(
    color: KColors.darkGrey.withOpacity(0.1),
    blurRadius: 50 ,
    spreadRadius: 7 ,
    offset: const Offset(0, 2)
  );

  static final horizontalCardShadow = BoxShadow(
      color: KColors.darkGrey.withOpacity(0.1),
      blurRadius: 50 ,
      spreadRadius: 7 ,
      offset: const Offset(0, 2)
  );
}

