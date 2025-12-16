import 'package:flutter/material.dart';

class kBottomSheetTheme {
  kBottomSheetTheme._();

  static BottomSheetThemeData lightBottomSheetTheme = BottomSheetThemeData(
    showDragHandle: true ,
    modalBackgroundColor: Colors.white ,
    backgroundColor: Colors.white ,
    constraints: BoxConstraints(minWidth: double.infinity) ,
    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)) ,
  );

  static BottomSheetThemeData darkBottomSheetTheme = BottomSheetThemeData(
    showDragHandle: true ,
    modalBackgroundColor: Colors.black ,
    backgroundColor: Colors.black ,
    constraints: BoxConstraints(minWidth: double.infinity) ,
    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)) ,
  );
}