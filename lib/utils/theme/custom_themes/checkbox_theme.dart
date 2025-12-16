import 'package:ecommerce_app/utils/consts/colors.dart';
import 'package:flutter/material.dart';

class kCheckBoxTheme{
  kCheckBoxTheme._();

  static CheckboxThemeData lightCheckBoxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)) ,
    checkColor: WidgetStateProperty.resolveWith((state){
      if(state.contains(WidgetState.selected)){
        return Colors.white ;
      }else{
        return Colors.black ;
      }
    }
    ) ,
    fillColor: WidgetStateProperty.resolveWith((state){
      if(state.contains(WidgetState.selected)){
        return KColors.primaryColor ;
      }else{
        return Colors.transparent ;
      }
    })
  );

  static CheckboxThemeData darkCheckBoxTheme = CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)) ,
      checkColor: WidgetStateProperty.resolveWith((state){
        if(state.contains(WidgetState.selected)){
          return Colors.white ;
        }else{
          return Colors.black ;
        }
      }
      ) ,
      fillColor: WidgetStateProperty.resolveWith((state){
        if(state.contains(WidgetState.selected)){
          return KColors.primaryColor ;
        }else{
          return Colors.transparent ;
        }
      })
  );
}