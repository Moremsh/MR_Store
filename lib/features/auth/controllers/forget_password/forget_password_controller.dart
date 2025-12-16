import 'package:ecommerce_app/features/auth/screens/password/forget_password.dart';
import 'package:ecommerce_app/features/auth/screens/password/reset_password.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../../data/repositories/auth/auth_repository.dart';
import '../../../../utils/exceptions/firebase_auth.dart';
import '../../../../utils/exceptions/firebase_exceptions.dart';
import '../../../../utils/helpers/network_manager.dart';
import '../../../../utils/popups/loaders.dart';

class ForgetPasswordController extends GetxController {
  static ForgetPasswordController get instance => Get.find();

  final email = TextEditingController();
  final forgetPasswordFormKey = GlobalKey<FormState>();

  sendPasswordResetEmail() async {
    try{

      final isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected){
        KLoaders.customToast(message: "No internet connection");
        return ;
      }

      if(!forgetPasswordFormKey.currentState!.validate()){
        return;
      }

      await AuthRepository.instance.sendPasswordResetEmail(email.text.trim());

      KLoaders.customToast(message: "Email link sent to reset your password ");
      Get.to(()=> ResetPasswordScreen(email: email.text.trim()));

    } on FirebaseAuthException catch (e) {
      throw KFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw KFirebaseException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  resendPasswordResetEmail(String email) async {
    try{
      final isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected){
        KLoaders.customToast(message: "No internet connection");
        return ;
      }

      await AuthRepository.instance.sendPasswordResetEmail(email);

      KLoaders.customToast(message: "Email link sent to reset your password ");

    } on FirebaseAuthException catch (e) {
      throw KFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw KFirebaseException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }


}