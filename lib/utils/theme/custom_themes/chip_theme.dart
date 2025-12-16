import 'package:flutter/material.dart';

class kChipTheme {
  kChipTheme._();

  static ChipThemeData lightChipTheme = ChipThemeData(
    disabledColor: Colors.grey.shade400 ,
    selectedColor: Colors.blue ,
    checkmarkColor: Colors.white ,
    padding: EdgeInsets.symmetric(vertical: 12 , horizontal: 12) ,
    labelStyle: TextStyle(color: Colors.black) ,
  );
  static ChipThemeData darkChipTheme = ChipThemeData(
    disabledColor: Colors.grey.shade400 ,
    selectedColor: Colors.blue ,
    checkmarkColor: Colors.white ,
    padding: EdgeInsets.symmetric(vertical: 12 , horizontal: 12) ,
    labelStyle: TextStyle(color: Colors.white) ,
  );

}