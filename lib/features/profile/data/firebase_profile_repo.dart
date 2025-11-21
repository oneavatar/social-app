import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:social_app/features/profile/domain/entities/profile_user.dart';
import 'package:social_app/features/profile/domain/repo/profile_repo.dart';

class FirebaseProfileRepo implements ProfileRepo {
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  @override
  Future<ProfileUser?> fetchUserProfile(String uid) async {
    try {
      //get user profile from firebase firestore
      final userdoc = await firebaseFirestore
          .collection('users')
          .doc(uid)
          .get();
      if (userdoc.exists) {
        final userdocData = userdoc.data();

        if (userdocData != null) {
          return ProfileUser(
            uid: uid,
            email: userdocData['email'],
            name: userdocData['name'],
            bio: userdocData['bio'] ?? '',
            profileImageUrl: userdocData['profileImageUrl'].toString(),
          );
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> updateUserProfile(ProfileUser updatedProfile) async {
    try {
      //convert profile user to json to store in firestore
      await firebaseFirestore
          .collection('users')
          .doc(updatedProfile.uid)
          .update({
            'bio': updatedProfile.bio,
            'profileImageUrl': updatedProfile.profileImageUrl,
          });
    } catch (e) {
      throw Exception(e);
    }
  }
}
