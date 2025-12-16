import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String username;
  String firstName;
  String lastName;
  String email;
  String phoneNumber;
  String profilePicture;


  // Constructor for UserModel.
  UserModel({
    required this.id,
    required this.email,
    required this.username,
    required this.firstName ,
    required this.lastName ,
    required this.phoneNumber ,
    required this.profilePicture,
  });

  static List<String> nameParts(fullName) => fullName.split(" ");

  // Static function to generate a username from the full name.
  static String generateUsername(fullName) {
    List<String> nameParts = fullName.split(" ");
    String firstName = nameParts[0].toLowerCase();
    String lastName = nameParts.length > 1 ? nameParts[1].toLowerCase() : "";

    String camelCaseUsername = "$firstName$lastName";
    return camelCaseUsername;
  }



  // Static function to create an empty user model.
  static UserModel empty() => UserModel(id: '', email: '', username: '', phoneNumber: '', profilePicture: '' ,firstName: '', lastName: '',);


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'username': username,
      'email': email,
      'phoneNumber': phoneNumber,
      'profilePicture': profilePicture,
    };
  }

  factory UserModel.fromSnapshot(DocumentSnapshot<Map<String,dynamic>> doc){
    if(doc.data() != null){
      final data = doc.data()! ;
      return UserModel(
        id: doc.id,
        email: data['email'] ?? '' ,
        lastName: data['lastName'] ?? '',
        firstName: data['firstName'] ?? '',
        phoneNumber: data['phoneNumber'] ?? '',
        profilePicture: data['profilePicture'] ?? '',
        username: data['username'] ?? ''
      );
    } else {
      return UserModel.empty();
    }
  }





}