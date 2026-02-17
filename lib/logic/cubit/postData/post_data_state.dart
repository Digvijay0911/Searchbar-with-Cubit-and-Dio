part of 'post_data_cubit.dart';

@immutable
sealed class PostDataState {}

final class PostDataInitial extends PostDataState {}

final class PostDataLoading extends PostDataState {}

final class PostDataLoadedForPosts extends PostDataState {
  final List<PostsModel> posts;
  PostDataLoadedForPosts(this.posts);
}

final class PostDataLoadedForPost extends PostDataState {
  final PostModel post;
  PostDataLoadedForPost(this.post);
}

final class PostDataError extends PostDataState {
  final String message;
  PostDataError(this.message);
}
