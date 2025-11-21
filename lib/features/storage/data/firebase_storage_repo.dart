import 'dart:io';
import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:social_app/features/storage/domain/storage_repo.dart';

class FirebaseStorageRepo implements StorageRepo {
  final FirebaseStorage storage = FirebaseStorage.instance;
  @override
  Future<String?> uploadProfileImageMobile(String path, String filename) {
    return _uploadFile(path, filename, 'profile_images');
  }

  @override
  Future<String?> uploadProfileImageWeb(String filename, Uint8List fileBytes) {
    return _uploadBytes(fileBytes, filename, 'profile_images');
  }
  /*
  post images upload images to storage 
  */

@override
  Future<String?> uploadPostImageMobile(String path, String fileName){
    return _uploadFile(path, fileName, 'post_images');
  }
@override
  Future<String?> uploadPostImageWeb(String fileName, Uint8List fileBytes){
    return _uploadBytes(fileBytes, fileName, 'post_images');
  }
  /*
helper methods - to upload files to storage

*/
  //moble platform (file)
  Future<String?> _uploadFile(
    String path,
    String filename,
    String folder,
  ) async {
    try {
      //get file
      final file = File(path);

      //find place to store
      final storageRef = storage.ref().child('$folder/$filename');

      //upload file
      final uploadTask = await storageRef.putFile(file);

      //get download url
      final downloadUrl = await uploadTask.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      return null;
    }
  }

  //web platform (bytes)
  Future<String?> _uploadBytes(
    Uint8List fileBytes,
    String filename,
    String folder,
  ) async {
    try {
      //find place to store
      final storageRef = storage.ref().child('$folder/$filename');

      //upload file
      final uploadTask = await storageRef.putData(fileBytes);

      //get download url
      final downloadUrl = await uploadTask.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      return null;
    }
  }
}
