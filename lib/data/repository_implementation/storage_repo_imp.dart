
import 'dart:io';

import 'package:degesh/domain/repositories/storage_repo.dart';
import 'package:firebase_storage/firebase_storage.dart';

class StorageRepoImp implements StorageRepo{

  @override
    Future<Map<String,dynamic>>uploadImage(File image,String folder) async{
   try{
      String imageurl = "";
      Reference reference = FirebaseStorage.instance.ref().child("$folder/${DateTime.now().microsecondsSinceEpoch}.png");
      await reference.putFile(image).whenComplete(() async {
        imageurl = await reference.getDownloadURL();
      });
    return {"status":true,"message":"image uploaded successfully","imageurl":imageurl};
    }catch(e){
      String error =  e.toString();
      return {"status":false,"message":error};
    }
  
  }


  @override
  Future<Map<String, dynamic>> updateImage(File image, String oldImage) async{
    try{
      String imageurl = "";
      Reference reference = FirebaseStorage.instance.refFromURL(oldImage);
      await reference.putFile(image).whenComplete(() async {
        imageurl = await reference.getDownloadURL();
      });
    return {"status":true,"message":"image uploaded successfully","imageurl":imageurl};
    }catch(e){
      String error =  e.toString();
      return {"status":false,"message":error};
    }
  }


  


  
   Future<Map<String,dynamic>> uploadDocument(String fileName,File document) async{
    try{
      String documenturl = "";
      Reference reference = FirebaseStorage.instance.ref().child('documents/$fileName/${DateTime.now().microsecondsSinceEpoch}.pdf');
      await reference.putFile(document).whenComplete(() async {
        documenturl = await reference.getDownloadURL();
      });
    return {"status":true,"message":"document uploaded successfully","documenturl":documenturl};
    }catch(e){
      String error =  e.toString();
      return {"status":false,"message":error};
    }
  }




  @override
  Future<Map<String, dynamic>> uploadAudio(File audio) async{
     try{
        String audiourl = "";
      Reference reference = FirebaseStorage.instance.ref().child('audios/${DateTime.now().microsecondsSinceEpoch.toString()}');
      await reference.putFile(audio).whenComplete(() async {
        audiourl =  await reference.getDownloadURL();
      });
    return {"status":true,"message":"audio uploaded successfully","audiourl":audiourl};
     }catch(e){
      throw Exception(e.toString());
     }
  }



@override
  Future<Map<String, dynamic>> updateDocument(File data, String oldData) async{
    try{
       String documenturl = "";
      Reference reference = FirebaseStorage.instance.refFromURL(oldData);
      await reference.putFile(data).whenComplete(() async {
        documenturl = await reference.getDownloadURL();
      });
    return {"status":true,"message":"image uploaded successfully","documenturl":documenturl};
    }catch(e){
      throw Exception(e.toString());
    }
      }



}