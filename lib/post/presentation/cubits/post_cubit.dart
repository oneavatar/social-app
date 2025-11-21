import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/features/storage/domain/storage_repo.dart';
import 'package:social_app/post/domain/entities/post.dart';
import 'package:social_app/post/domain/repos/post_repo.dart';
import 'package:social_app/post/presentation/cubits/post_states.dart';

class PostCubit extends Cubit<PostStates> {
  final PostRepo postRepo;
  final StorageRepo storageRepo;

  PostCubit({required this.postRepo, required this.storageRepo})
    : super(PostsInitial());

  //create new post
  Future<void> createPost(
    Post post, {
    String? imagePath,
    Uint8List? imageBytes,
  }) async {
    String? imageUrl;
    try {
      //handel image upload for mobile platform (using file path)
      if (imagePath != null) {
        emit(PostsUploading());
        imageUrl = await storageRepo.uploadPostImageMobile(
          imagePath,
          post.id,
        );
      }
      //handel image upload for web platform (using file bytes)
      else if (imageBytes != null) {
        emit(PostsUploading());
        imageUrl = await storageRepo.uploadPostImageWeb(post.id, imageBytes);
      }
      // give image url to post
      final newPost = post.copyWith(imageUrl: imageUrl);

      //create post in the backend
      postRepo.createPost(newPost);

      //refetch all post
      fetchAllPosts();
    } catch (e) {
      emit(PostsError('Failed to fetch posts: $e'));
    }
  }

  //fetch all posts
  Future<void> fetchAllPosts() async {
    try {
      emit(PostsLoading());
      final posts = await postRepo.fetchAllPosts();
      emit(Postsloaded(posts));
    } catch (e) {
      emit(PostsError('Failed to fetch posts: $e'));
    }
  }

  //delete a post
  Future<void> deletePost(String postId) async {
    try {
      await postRepo.deletePost(postId);
    } catch (e) {}
  }
}
