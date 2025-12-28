

import 'dart:io';
abstract class StorageRepo{
  Future<Map<String,dynamic>> uploadImage(File image,String folder);
  Future<Map<String,dynamic>> updateImage(File image,String oldImage);
   Future<Map<String,dynamic>> uploadDocument(String fileName,File document);
   Future<Map<String,dynamic>> uploadAudio(File audio);
     Future<Map<String,dynamic>> updateDocument(File data,String oldData);
    
  
}