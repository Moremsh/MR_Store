import 'package:ecommerce_app/data/repositories/auth/auth_repository.dart';
import 'package:ecommerce_app/features/auth/screens/signup/verify_email_screen.dart';
import 'package:ecommerce_app/features/personalization/models/user_model.dart';
import 'package:ecommerce_app/utils/helpers/network_manager.dart';
import 'package:ecommerce_app/utils/popups/fullscreen_loader.dart';
import 'package:ecommerce_app/utils/popups/loaders.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../../data/repositories/user/user_repository.dart';

class SignupController extends GetxController{
  static SignupController get instance => Get.find();

  final privacyPolicy = false.obs;
  final hidePass = true.obs;
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final username = TextEditingController();
  final phone = TextEditingController();
  final signUpFormKey = GlobalKey<FormState>();

  Future<void> signup() async{
    try {

      // check connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected) return ;


      // check form validation
      if(!signUpFormKey.currentState!.validate())  return ;


      // check Privacy and policies
      if(!privacyPolicy.value){
          KLoaders.customToast(
              message: "You must read and accept privacy policy & Terms of use"
          );
        return ;
      }

      // Register user
      final userCredential = await AuthRepository.instance.registerWithEmailAndPassword(email.text.trim(), password.text.trim());

      final newUser = UserModel(
        id: userCredential.user!.uid,
        email: email.text.trim(),
        username: username.text.trim(),
        firstName: firstName.text.trim(),
        lastName: lastName.text.trim(),
        phoneNumber: phone.text.trim(),
        profilePicture: "",
      );

      final userRepository = Get.put(UserRepository());
      await userRepository.saveUserRecord(newUser);

      KFullScreenLoader.stopLoading();

      KLoaders.customToast(message: 'Your account has been created !!');
      Get.to(()=> VerifyEmailScreen(email: email.text.trim(),));

    }catch (e) {
      KLoaders.customToast(message: 'error is ${e.toString()}');
    }
  }
}
