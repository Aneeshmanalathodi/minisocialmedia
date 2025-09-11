import 'package:minisocialmediafeed/domain/entities/postentity.dart';
import 'package:minisocialmediafeed/domain/entities/userentitity.dart';

abstract class PostRepository {
  Future<List<Post>> fetchPosts(int page, int limit);
  Future<User> fetchUser(int userId);
    Future<void> likePost(int postId);
  Future<void> unlikePost(int postId);
  Future<void> cachePosts(List<Post> posts);
  Future<List<Post>> getCachedPosts();
}