import 'package:ecommerce_app/data/repositories/user/user_repository.dart';
import 'package:ecommerce_app/features/personalization/controllers/user_controller.dart';
import 'package:ecommerce_app/features/personalization/screens/profile/profile_screen.dart';
import 'package:ecommerce_app/utils/helpers/network_manager.dart';
import 'package:ecommerce_app/utils/popups/loaders.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class UpdateUserController extends GetxController{
  static UpdateUserController get instance => Get.find();

  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final userController = UserController.instance;
  final userRepo = Get.put(UserRepository());
  final GlobalKey<FormState> updateFormKey = GlobalKey();


  @override
  void onInit() {
    initializeNames();
    super.onInit();
  }

  Future<void> initializeNames()async {
    firstName.text = userController.user.value.firstName;
    lastName.text = userController.user.value.lastName;
  }

  Future<void> updateUserName()async{
    try{

      final isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected) return;

      if(!updateFormKey.currentState!.validate()) return ;

      Map<String , dynamic> name = {'firstName' : firstName.text.trim() , 'lastName' : lastName.text.trim()};
      await userRepo.updateSingleField(name) ;

      userController.user.value.firstName = firstName.text.trim();
      userController.user.value.lastName = lastName.text.trim();

      KLoaders.successSnackBar(title: 'Congratulations', message: 'Your name has been updated ');

      Get.off(ProfileScreen());
    }catch(e){
      KLoaders.errorSnackBar(title: "Oh Snap", message: e.toString());
    }
  }
}