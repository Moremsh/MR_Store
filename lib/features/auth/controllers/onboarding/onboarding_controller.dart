import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../screens/login/login_screen.dart';

class OnBoardingController extends GetxController{
  static OnBoardingController get instance => Get.find();

  final PageController pageController = PageController();
  final currentIndex = 0.obs ;


  void updatePageIndicator(index){currentIndex.value = index ;}

  void dotNavigatorClick(index){
    currentIndex.value = index ;
    pageController.jumpTo(index);
  }

  void nextPage(){
    if(currentIndex.value == 2){
      final storage = GetStorage();
      storage.write("isFirstTime", false);
      Get.offAll(()=> const LoginScreen());
    }else{
      currentIndex.value += 1 ;
      pageController.jumpToPage(currentIndex.value);
    }

  }

  void skipPage(){
    currentIndex.value = 2 ;
    pageController.jumpToPage(currentIndex.value);
  }
}