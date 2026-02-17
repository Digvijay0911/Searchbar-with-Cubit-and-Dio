import 'package:dio/dio.dart';
import 'package:searchbar_demo/data/models/PostModel.dart';
import 'package:searchbar_demo/data/models/PostsModel.dart';
import 'package:searchbar_demo/data/repositories/api/Api.dart';

class PostRepository {
  Api api = Api();

  Future<List<PostsModel>> fetchPosts() async {
    try {
      final Response response = await api.sendRequest.get('/posts');

      final List<dynamic> postMaps = response.data as List<dynamic>;
      return postMaps
          .map((data) => PostsModel.fromJson(data as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      print(e);
      rethrow;
    }
  }

  Future<PostModel> fetchPost(int id) async {
    try {
      final Response response = await api.sendRequest.get('/posts/$id');
      if (response.statusCode == 200) {
        final Map<String, dynamic> postMap =
            response.data as Map<String, dynamic>;
        return PostModel.fromJson(postMap);
      }
      throw Exception('Failed to load post: ${response.statusCode}');
    } on DioException catch (e) {
      print(e);
      rethrow;
    }
  }
}
