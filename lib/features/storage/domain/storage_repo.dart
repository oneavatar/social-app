import 'dart:typed_data';

abstract class StorageRepo {
  //upload profile image on mobile platform
  Future<String?> uploadProfileImageMobile(String path, String filename);

  //upload profile image for web platform
  Future<String?> uploadProfileImageWeb(String filename, Uint8List fileBytes);

  //upload post image on mobile platform
  Future<String?> uploadPostImageMobile(String path, String filename);

  //upload post image for web platform
  Future<String?> uploadPostImageWeb(String filename, Uint8List fileBytes);
}
