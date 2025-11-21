import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/features/profile/domain/repo/profile_repo.dart';
import 'package:social_app/features/profile/presentation/cubits/profile_states.dart';
import 'package:social_app/features/storage/domain/storage_repo.dart';

class ProfileCubit extends Cubit<ProfileStates> {
  final ProfileRepo profileRepo;
  final StorageRepo storageRepo;
  ProfileCubit({required this.profileRepo, required this.storageRepo})
    : super(ProfileInitial());

  //fetch user profile USING REPO
  Future<void> fetchUserProfile(String uid) async {
    emit(ProfileLoading());
    try {
      final user = await profileRepo.fetchUserProfile(uid);
      if (user != null) {
        emit(ProfileLoaded(user));
      } else {
        emit(ProfileError('User profile not found'));
      }
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  //update user bio and profile image url
  Future<void> updateProfile({
    required String uid,
    String? newbio,
    Uint8List? imageBytes,
    String? imageMoblePath,
  }) async {
    emit(ProfileLoading());
    try {
      final currentUser = await profileRepo.fetchUserProfile(uid);
      if (currentUser == null) {
        emit(ProfileError('Failed to fetch user to update profile'));
        return;
      }
      //profile picture update
      String? imageDownloadUrl;

      if (imageBytes != null || imageMoblePath != null) {
        if (imageBytes != null) {
          //web platform
          imageDownloadUrl = await storageRepo.uploadProfileImageWeb(
            uid,
            imageBytes,
          );
        } else if (imageMoblePath != null) {
          //mobile platform
          imageDownloadUrl = await storageRepo.uploadProfileImageMobile(
            imageMoblePath,
            uid,
          );
        }
        if (imageDownloadUrl != null){
          emit(ProfileError('Failed to upload profile image'));
          return;
        }
      }

      //update new profile
      final updatedProfile = currentUser.copyWith(
        newbio: newbio ?? currentUser.bio,
        newprofileImageUrl: imageDownloadUrl ?? currentUser.profileImageUrl,
      );

      //update in firebase using repo
      await profileRepo.updateUserProfile(updatedProfile);

      //refetch updated profile
      await fetchUserProfile(uid);
    } catch (e) {
      emit(ProfileError("Failed to update profile: $e"));
    }
  }
}
