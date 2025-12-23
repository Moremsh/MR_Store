import 'package:ecommerce_app/data/repositories/auth/auth_repository.dart';
import 'package:ecommerce_app/utils/popups/loaders.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../utils/helpers/network_manager.dart';
import '../../../personalization/controllers/user_controller.dart';

class LoginController extends GetxController{
  static LoginController get instance => Get.find();

  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();
  final localStorage = GetStorage();
  final rememberMe = false.obs;
  final hidePass = true.obs;
  final userController = Get.put(UserController());


  @override
  void onInit() {
    if(rememberMe.value){
      email.text = localStorage.read('REMEMBER_ME_EMAIL') ;
      password.text = localStorage.read('REMEMBER_ME_PASSWORD') ;
    }else{
      email.text = '';
      password.text = '';
    }

    super.onInit();
  }


  Future<void> signInWithEmailAndPassword() async{
    try{
      final isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected) return ;


      // check form validation
      if(!loginFormKey.currentState!.validate())  return ;

      if(rememberMe.value){
        localStorage.write("REMEMBER_ME_EMAIL", email.text.trim());
        localStorage.write("REMEMBER_ME_PASSWORD", password.text.trim());
      }

      final userCredential = await AuthRepository.instance.signInWithEmailAndPassword(email.text.trim(), password.text.trim());

      AuthRepository.instance.screenRedirect();

    }catch(e){
      KLoaders.customToast(message: "Error is : ${e.toString()}");
    }
  }

  Future<void> googleSignIn() async{
    try{
      final isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected){
        KLoaders.customToast(message: "No internet connection");
        return ;
      }

      final userCredentials = await AuthRepository.instance.signInWithGoogle();

      await userController.saveUserRecord(userCredentials);

      AuthRepository.instance.screenRedirect();
    }catch(e){
      KLoaders.customToast(message: "Error is : ${e.toString()}");
    }
  }
}