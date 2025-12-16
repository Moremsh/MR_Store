import 'package:flutter/material.dart';

import '../../consts/colors.dart';

class kElevatedBtnTheme{
  kElevatedBtnTheme._();

  static ElevatedButtonThemeData lightElevatedTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0 ,
      foregroundColor: Colors.white,
      backgroundColor: KColors.primaryColor,
      disabledBackgroundColor: Colors.grey,
      disabledForegroundColor: Colors.grey,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      side: const BorderSide(color: KColors.primaryColor),
      padding: const EdgeInsets.symmetric(vertical: 18),
      textStyle: const TextStyle(fontSize: 16 , fontWeight: FontWeight.w600 , color: Colors.white),
    )
  );

  static ElevatedButtonThemeData darkElevatedTheme = ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0 ,
        foregroundColor: Colors.white,
        backgroundColor: KColors.primaryColor,
        disabledBackgroundColor: Colors.grey,
        disabledForegroundColor: Colors.grey,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: const BorderSide(color: KColors.primaryColor),
        padding: const EdgeInsets.symmetric(vertical: 18),
        textStyle: const TextStyle(fontSize: 16 , fontWeight: FontWeight.w600 , color: Colors.white),
      )
  );
}