import 'package:social_app/post/domain/entities/post.dart';

abstract class PostStates {}

//initial
class PostsInitial extends PostStates {}

//loading..
class PostsLoading extends PostStates {}

//uploading
class PostsUploading extends PostStates {}

//error
class PostsError extends PostStates {
  final String message;
  PostsError(this.message);
}

//loaded
class Postsloaded extends PostStates {
  final List<Post> posts;
  Postsloaded(this.posts);
}
