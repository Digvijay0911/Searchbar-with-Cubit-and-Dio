import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:searchbar_demo/data/models/PostModel.dart';
import 'package:searchbar_demo/data/models/PostsModel.dart';
import 'package:searchbar_demo/data/repositories/posts/postRepository.dart';

part 'post_data_state.dart';

class PostDataCubit extends Cubit<PostDataState> {
  PostDataCubit() : super(PostDataInitial());

  PostRepository postRepository = PostRepository();

  Future<void> fetchPosts([int? id]) async {
    try {
      if (id != null) {
        emit(PostDataLoading());
        final PostModel postModel = await postRepository.fetchPost(id);
        emit(PostDataLoadedForPost(postModel));
      } else {
        emit(PostDataLoading());
        final List<PostsModel> postModels = await postRepository.fetchPosts();
        emit(PostDataLoadedForPosts(postModels));
      }
    } catch (e) {
      emit(PostDataError(e.toString()));
    }
  }
}
