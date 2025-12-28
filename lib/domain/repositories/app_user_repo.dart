import 'package:degesh/data/models/app_user.dart';

abstract class AppUserRepo{
  Future<AppUser?> getUserById(String uid);
  Future<String?> getLoggedUser();
   Future<Map<String,dynamic>> signupUser(Map user);
   Future<String?>updateTerms(String uid);
   Future<String?>updateImage(Map userData,String uid);
   Future<Map<String,dynamic>?>loginUser(String phone,String password);
   Future<AppUser?>updateUser(Map user,String? newImage);
   Future<String?>signout();
   Future<List<AppUser>>getUsers();
   Future<Map<String,dynamic>> verifyPhoneNumber(String phoneNumber);
}