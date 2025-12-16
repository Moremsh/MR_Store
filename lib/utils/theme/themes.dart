import 'package:ecommerce_app/utils/theme/custom_themes/appbar_theme.dart';
import 'package:ecommerce_app/utils/theme/custom_themes/bottomsheet_theme.dart';
import 'package:ecommerce_app/utils/theme/custom_themes/checkbox_theme.dart';
import 'package:ecommerce_app/utils/theme/custom_themes/elevatedbtn_theme.dart';
import 'package:ecommerce_app/utils/theme/custom_themes/inputdecoration_theme.dart';
import 'package:ecommerce_app/utils/theme/custom_themes/text_themes.dart';
import 'package:flutter/material.dart';

import '../consts/colors.dart';
import 'custom_themes/chip_theme.dart';
import 'custom_themes/outlinedbtn_theme.dart';

class kAppThemes {
  kAppThemes._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true ,
    fontFamily: 'Poppins',
    primaryColor: KColors.primaryColor,
    textTheme: kTextTheme.lightTextTheme,
    brightness: Brightness.light,
    scaffoldBackgroundColor: KColors.white,
    elevatedButtonTheme: kElevatedBtnTheme.lightElevatedTheme,
    chipTheme: kChipTheme.lightChipTheme,
    appBarTheme: kAppBarTheme.lightAppBarTheme,
    bottomSheetTheme: kBottomSheetTheme.lightBottomSheetTheme,
    checkboxTheme: kCheckBoxTheme.lightCheckBoxTheme ,
    outlinedButtonTheme: kOutlinedBtnTheme.lightOutlinedTheme,
    inputDecorationTheme: kInputDecorationTheme.lightInputDecorationTheme
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true ,
    fontFamily: 'Poppins',
    primaryColor: KColors.primaryColor,
    textTheme: kTextTheme.darkTextTheme,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: KColors.black,
    elevatedButtonTheme: kElevatedBtnTheme.darkElevatedTheme,
    chipTheme: kChipTheme.darkChipTheme,
    appBarTheme: kAppBarTheme.darkAppBarTheme,
    bottomSheetTheme: kBottomSheetTheme.darkBottomSheetTheme,
    checkboxTheme: kCheckBoxTheme.darkCheckBoxTheme ,
    outlinedButtonTheme: kOutlinedBtnTheme.darkOutlinedTheme,
    inputDecorationTheme: kInputDecorationTheme.darkInputDecorationTheme

  );
}