import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';

class AppUserRepoImp implements AppUserRepo{
  CollectionReference userCollection = FirebaseFirestore.instance.collection("users");
  FirebaseAuth firebaseAuth = FirebaseAuth.instance;


  @override
  Future<AppUser?> getUserById(String uid) async{
    try{
      final userSnapShot = await userCollection.doc(uid).get();
      if(userSnapShot.exists){
      final AppUser user = AppUser.fromJson(userSnapShot.data() as Map<String,dynamic>);
      return user;
      }else{
        return null;
      }
    }catch(e){
      throw Exception("can't get user ${e.toString()}");
    }
  }



  @override
  Future<String?> getLoggedUser() async{
    String responseData;
    final loggedUser = firebaseAuth.currentUser;
    if(loggedUser == null){
      responseData =  "no logged user";
    }else{
      responseData = loggedUser.uid;
    }
    return responseData;
  }


  @override
  Future<Map<String,dynamic>> signupUser(Map user) async{
    try{
        var checkEmail = await userCollection.where("email",isEqualTo:user["email"]).get();
      if(checkEmail.size > 0){
        return   {"status" : false,"message" : "user with email already exist"};
      }
      var checkUser = await userCollection.where("phone",isEqualTo: user["phone"]).get();
      if(checkUser.size > 0){
        return {"status" : false,"message" :  "user with this phone number already exits"};
      }

       // register user in auth with email and password
        UserCredential cred = await firebaseAuth.createUserWithEmailAndPassword(
          email: user["email"],
          password: user["password"],
        );
        // add user to your  firestore database
        //print(cred.user!.uid);
         if (cred.user == null) return {"status" : false,"message" : "user could not be registered please try again"};
        //await cred.user!.sendEmailVerification();
        await userCollection.doc(cred.user!.uid).set({
          'title' : user["title"],
          'name': user["name"],
          'uid': cred.user!.uid,
          'email': user["email"],
          'wallet' : 0.00,
           'phone' : user["phone"],
           'country' : user["country"],
           'state' : user["state"],
           'city' :  user["city"],
           'address' : "",
           "position" : "",
           'age' :     0,
           'gender' : '',
           'image' : "no image",
           'status' : "registered",
           'usertype' : user["usertype"],
           "terms" : false,
           "online_status" : "offline"
        });
       return {"status":true,"uid":cred.user!.uid};
    } on FirebaseAuthException catch (e) {
  if (e.code == 'weak-password') {
     return {"status":false,"message":'The password provided is too weak'};
  } else if (e.code == 'email-already-in-use') {
     return {"status":false,"message":'An account already exists for this email.'};
  }else{
    return {"status" : false,"message" : "user could not be registered"};
  }

    }catch(e){
      String error = e.toString();
        throw Exception(error);
    }
  }



  Future<String?>updateTerms(String uid) async{
    String message;
    try{
      var user = await userCollection.doc(uid).get();
      if(user.exists){
           await userCollection.doc(uid).update({
              "terms" : true
            });
          message = "terms updated successfully";
      }else{
         message = "terms could not be updated please try again";
      }
      return message;
    }catch(e){
      throw Exception(e.toString());
    }
  }


   @override
  Future<String?>updateImage(Map userData,String uid) async{
      String responseMessage;
    try{
       await userCollection.doc(uid).update({
        "image" : userData["image"],
        "age" : userData["age"],
        "address" : userData["address"],
        "gender" : userData["gender"]
       });
       responseMessage = "update successful";
       return responseMessage;
    }catch(e){
      throw Exception(e.toString());
    }
      }





   

 
 @override
 Future<Map<String,dynamic>?>loginUser(String phone,String password) async{
  try{
    var checkPhone = await userCollection.where("phone",isEqualTo:phone).get();
    if(checkPhone.size > 0){
       await firebaseAuth.signInWithEmailAndPassword(email: checkPhone.docs[0]["email"], password: password);
       var loggedUser = firebaseAuth.currentUser;
       var userDetails = await userCollection.doc(loggedUser!.uid).get();
        AppUser user = AppUser(address: userDetails["address"], age: userDetails["age"], city: userDetails["city"], country: userDetails["country"], 
        email: userDetails["email"], gender: userDetails["gender"], image: userDetails["image"], name: userDetails["name"], phone: phone, position: userDetails["position"],
         state: userDetails["state"], onlineStatus: userDetails["online_status"],
        status: userDetails["status"], terms: userDetails["terms"], title: userDetails["title"], uid: userDetails["uid"], usertype: userDetails["usertype"], wallet: userDetails["wallet"]);
        return  {"status" : true,"user" : user};
    }else{
      return {"status" : false,"message" : "user with this phone number does not exist"};
    }
  }catch(e){
    throw Exception(e.toString());
  }
 }

@override
Future<AppUser?>updateUser(Map user,String? newImage) async{
  try{

    if(newImage != null){
      await userCollection.doc(user["uid"]).update({
        "image" : newImage
      });
    }


    if(user["name"].isNotEmpty){
      await userCollection.doc(user["uid"]).update({
        "name" : user["name"]
      });
    }

    if(user["country"].isNotEmpty && user["state"].isNotEmpty && user["city"].isNotEmpty){
      await userCollection.doc(user["uid"]).update({
        "country" : user["country"],
        "state" : user["country"],
        "city" : user["city"]
      });
    }

   

    if(user["phone"].isNotEmpty){
      await userCollection.doc(user["uid"]).update({
        "phone" : user["phone"]
      });
    }

    if(user["address"].isNotEmpty){
      await userCollection.doc(user["uid"]).update({
        "address" : user["address"]
      });
    }

    final userSnapshot = await userCollection.doc(user["uid"]).get();
    final AppUser newUser = AppUser.fromJson(userSnapshot.data() as Map<String,dynamic>);
    return newUser;
  }catch(e){
    throw Exception(e.toString());
  }
}

  @override
 Future<List<AppUser>> getUsers() async{
  try{
    final usersSnapshot = await userCollection.where("usertype",isEqualTo: "Personal User").get();
    final List<AppUser> users = usersSnapshot.docs.map((doc) => AppUser.fromJson(doc.data() as Map<String,dynamic>)).toList();
    return  users;
  }catch(e){
    throw Exception(e.toString());
  }
 }



  Future<String?> signout() async{
    await firebaseAuth.signOut();
    return "signout successful";
  }


  @override
  Future<Map<String, dynamic>> verifyPhoneNumber(String phoneNumber) async{
    try{
        var checkNumber = await userCollection.where("phone",isEqualTo: phoneNumber).where("usertype",isEqualTo:"Personal User").get();
                               if(checkNumber.size == 0){
                                 return {"status" : false,"message" : "user with this phone number does not exist"};
                               }else{
                               AppUser user = AppUser.fromJson(checkNumber.docs[0].data() as Map<String,dynamic>);
                               return {"status" : true,"user" : user};
                               }
    }catch(e){
      throw Exception(e.toString());
    }
  }





}