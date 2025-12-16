import 'dart:async';
import 'package:ecommerce_app/common/widgets/success_screen/success_screen.dart';
import 'package:ecommerce_app/utils/consts/image_strings.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../../../../data/repositories/auth/auth_repository.dart';
import '../../../../utils/consts/texts.dart';

class VerifyEmailController extends GetxController{
  static VerifyEmailController get instance => Get.find();

  @override
  void onInit() {
    sendEmailVerification();
    setTimerAutoRedirect();
    super.onInit();
  }

  void sendEmailVerification() async {
    try{
      await AuthRepository.instance.sendEmailVerification();
    }catch(e){
      print("error is : ${e.toString()}");
    }
  }

  void setTimerAutoRedirect(){
    Timer.periodic(const Duration(seconds: 1), (timer)async{
      await FirebaseAuth.instance.currentUser?.reload();
      final user = FirebaseAuth.instance.currentUser;
      if(user?.emailVerified ?? false){
        timer.cancel();
        Get.off(()=> SuccessScreen(
            title: KTexts.kEmailVerificationTitle,
            subtitle: KTexts.kEmailVerificationSubTitle,
            image: KImageStrings.successfullyRegisterAnimation,
            onPressed: ()=> AuthRepository.instance.screenRedirect()
          )
        );
      }
    } );
  }

  void checkEmailVerification()async{
        final currentUser = FirebaseAuth.instance.currentUser;
        if(currentUser !=null && currentUser.emailVerified ){
          Get.off(()=> SuccessScreen(
              title: KTexts.kEmailVerificationTitle,
              subtitle: KTexts.kEmailVerificationSubTitle,
              image: KImageStrings.successfullyRegisterAnimation,
              onPressed: ()=> AuthRepository.instance.screenRedirect()
            )
          );
        }

      }


}