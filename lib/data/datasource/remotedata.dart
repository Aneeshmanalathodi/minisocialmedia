import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:minisocialmediafeed/domain/entities/postentity.dart';
import 'package:minisocialmediafeed/domain/entities/userentitity.dart';

class RemoteDataSource {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String imageBaseUrl = 'https://picsum.photos/200/300';
  static const String videoBaseUrl = 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4';

  Future<List<Post>> fetchPosts(int page, int limit) async {
    // We'll simulate pagination by using page and limit.
    // Since jsonplaceholder doesn't support pagination, we'll simulate it.
    final response = await http.get(Uri.parse('$baseUrl/posts'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      // We'll generate media for some posts.
      List<Post> posts = [];
      for (int i = 0; i < data.length; i++) {
        // For demo, we'll generate media for even-indexed posts.
        List<Media> media = [];
        if (i % 2 == 0) {
          media.add(Media(
            id: i,
            url: imageBaseUrl,
            type: MediaType.image,
          ));
        } else if (i % 3 == 0) {
          media.add(Media(
            id: i,
            url: videoBaseUrl,
            type: MediaType.video,
          ));
        }

        posts.add(Post(
          id: data[i]['id'],
          userId: data[i]['userId'],
          userName: data[i]['userName'],
          userAvatar: data[i]['userAvatar'],
          title: data[i]['title'],
          body: data[i]['body'],
          date: DateTime.now().subtract(Duration(days: i)),
          media: media,
          likes: i * 10,
          comments: i * 2,
        ));
      }
      // Simulate pagination: return only the posts for the given page and limit.
      int start = page * limit;
      int end = start + limit;
      if (start >= posts.length) {
        return [];
      }
      if (end > posts.length) {
        end = posts.length;
      }
      return posts.sublist(start, end);
    } else {
      throw Exception('Failed to load posts');
    }
  }

  Future<User> fetchUser(int userId) async {
    final response = await http.get(Uri.parse('$baseUrl/users/$userId'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return User(
        id: data['id'],
        name: data['name'],
        username: data['username'],
        email: data['email'],
        avatarUrl: 'https://i.pravatar.cc/150?img=$userId',
      );
    } else {
      throw Exception('Failed to load user');
    }
  }

  Future<void> likePost(int postId) async {}

  Future<void> unlikePost(int postId) async {}
}