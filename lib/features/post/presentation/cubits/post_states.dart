/*

POST STATES

 */

import 'package:instagram_clone/features/post/domain/entities/post.dart';

abstract class PostState {}

// intitial
class PostsInitial extends PostState {}

// loading
class PostsLoading extends PostState {}

// uploading
class PostUploading extends PostState {}

// error
class PostsError extends PostState {
  final String message;
  PostsError(this.message);
}

// loaded
class PostsLoaded extends PostState {
  final List<Post> posts;
  PostsLoaded(this.posts);
}
