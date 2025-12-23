import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/data/repositories/auth/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../features/personalization/models/user_model.dart';
import '../../../utils/exceptions/firebase_auth.dart';
import '../../../utils/exceptions/firebase_exceptions.dart';

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> saveUserRecord(UserModel user) async {
    try{
      await _db.collection('Users').doc(user.id).set(user.toJson());
    }on FirebaseAuthException catch (e) {
      throw KFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw KFirebaseException(e.code).message;
    } catch(error){
      throw "Something went wrong";
    }
  }

  Future<UserModel> fetchUserDetails() async {
    try{
      final docSnapshot = await _db.collection("Users").doc(AuthRepository.instance.authUser!.uid).get();
      if(docSnapshot.exists){
        return UserModel.fromSnapshot(docSnapshot);
      }else{
        return UserModel.empty();
      }
    }on FirebaseAuthException catch (e) {
      throw KFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw KFirebaseException(e.code).message;
    } catch(error){
      throw "Something went wrong";
    }
  }

  Future<void> updateUserDetails(UserModel user) async {
    try{
      await _db.collection("Users").doc(user.id).update(user.toJson());
    }on FirebaseAuthException catch (e) {
      throw KFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw KFirebaseException(e.code).message;
    } catch(error){
      throw "Something went wrong";
    }
  }

  Future<void> updateSingleField(Map<String , dynamic> json) async {
    try{
      await _db.collection("Users").doc(AuthRepository.instance.authUser!.uid).update(json);
    }on FirebaseAuthException catch (e) {
      throw KFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw KFirebaseException(e.code).message;
    } catch(error){
      throw "Something went wrong";
    }
  }
  Future<void> deleteUserRecord(String id) async {
    try{
      await _db.collection("Users").doc(id).delete();
    }on FirebaseAuthException catch (e) {
      throw KFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw KFirebaseException(e.code).message;
    } catch(error){
      throw "Something went wrong";
    }
  }

  Future<String> uploadImage(String path, XFile image)async{
    try{
      final ref = Supabase.instance.client.storage.from('images');
      await ref.upload(path,image as File);
      final url = ref.getPublicUrl(path);
      return url ;

    }on FirebaseAuthException catch (e) {
      throw KFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw KFirebaseException(e.code).message;
    } catch(error){
      throw "Something went wrong";
    }
  }

}