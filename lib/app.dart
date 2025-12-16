import 'package:ecommerce_app/bindings/general_binding.dart';
import 'package:ecommerce_app/utils/consts/colors.dart';
import 'package:ecommerce_app/utils/theme/themes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      title: 'Flutter Demo',
      theme: kAppThemes.lightTheme,
      initialBinding: GeneralBinding(),
      darkTheme: kAppThemes.darkTheme,
      home: const Scaffold(backgroundColor: KColors.primaryColor,body: Center(child: CircularProgressIndicator(color: Colors.white,),),),
    );
  }
}
