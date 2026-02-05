import 'package:dio/dio.dart';

import '../../../../core/config/api_config.dart';
import '../../../../core/exceptions/app_exceptions.dart';
import '../../posts.dart';

/// Abstract class defining the contract for remote post data access
abstract class PostsRemoteDataSource {
  /// Fetches a list of posts from the remote API
  Future<List<PostModel>> getPosts();

  /// Fetches comments for a specific post from the remote API
  Future<List<CommentModel>> getCommentsByPostId(int postId);
}

/// Implementation of [PostsRemoteDataSource] using Dio HTTP client
class PostsRemoteDataSourceImpl implements PostsRemoteDataSource {
  PostsRemoteDataSourceImpl({required this.dio});

  final Dio dio;

  @override
  Future<List<PostModel>> getPosts() async {
    try {
      final response = await dio.get('${ApiConfig.baseUrl}/posts');

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        try {
          return data.map((json) => PostModel.fromJson(json as Map<String, dynamic>)).toList();
        } catch (e) {
          throw ParseException(message: 'Failed to parse posts: $e');
        }
      } else {
        throw NetworkException(message: 'Failed to load posts', statusCode: response.statusCode);
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw TimeoutException(message: 'Request timeout while fetching posts');
      } else if (e.type == DioExceptionType.unknown) {
        throw NetworkException(
          message: 'Network error: ${e.message}',
          statusCode: e.response?.statusCode,
        );
      } else {
        throw ApiException(message: 'API error: ${e.message}');
      }
    } catch (e) {
      throw ApiException(message: 'Unexpected error: $e');
    }
  }

  @override
  Future<List<CommentModel>> getCommentsByPostId(int postId) async {
    try {
      final response = await dio.get('${ApiConfig.baseUrl}/posts/$postId/comments');

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        try {
          return data.map((json) => CommentModel.fromJson(json as Map<String, dynamic>)).toList();
        } catch (e) {
          throw ParseException(message: 'Failed to parse comments: $e');
        }
      } else {
        throw NetworkException(message: 'Failed to load comments', statusCode: response.statusCode);
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw TimeoutException(message: 'Request timeout while fetching comments');
      } else if (e.type == DioExceptionType.unknown) {
        throw NetworkException(
          message: 'Network error: ${e.message}',
          statusCode: e.response?.statusCode,
        );
      } else {
        throw ApiException(message: 'API error: ${e.message}');
      }
    } catch (e) {
      throw ApiException(message: 'Unexpected error: $e');
    }
  }
}
