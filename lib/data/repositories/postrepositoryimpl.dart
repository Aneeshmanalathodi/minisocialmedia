import 'package:minisocialmediafeed/data/datasource/postdatasource.dart';
import 'package:minisocialmediafeed/data/datasource/remotedata.dart';
import 'package:minisocialmediafeed/domain/entities/postentity.dart';
import 'package:minisocialmediafeed/domain/entities/userentitity.dart';
import 'package:minisocialmediafeed/domain/repositories/postrepository.dart';

class PostRepositoryImpl extends PostRepository {
  final RemoteDataSource remoteDataSource;

  PostRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Post>> fetchPosts(int page, int limit) async {
    try {
      final posts = await remoteDataSource.fetchPosts(page, limit);
      await cachePosts(posts);
      return posts;
    } catch (e) {
      // If remote fails, return cached posts
      return await getCachedPosts();
    }
  }

  @override
  Future<User> fetchUser(int userId) {
    return remoteDataSource.fetchUser(userId);
  }
    @override
  Future<void> likePost(int postId) async {
    await remoteDataSource.likePost(postId);
  }
    @override
  Future<void> unlikePost(int postId) async {
    await remoteDataSource.unlikePost(postId);
  }

  @override
  Future<void> cachePosts(List<Post> posts) async {
    await LocalDatabase.cachePosts(posts);
  }

  @override
  Future<List<Post>> getCachedPosts() async {
    return await LocalDatabase.getCachedPosts();
  }
}