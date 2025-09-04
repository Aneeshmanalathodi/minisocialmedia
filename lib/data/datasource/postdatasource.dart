import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:minisocialmediafeed/data/models/postmodel.dart';
import 'package:minisocialmediafeed/domain/entities/postentity.dart';

class LocalDatabase {
  static const String postsBox = 'posts';

  static Future<void> init() async {
    await Hive.initFlutter();
    // We don't need to register adapters for Post because we are storing as string.
  }

  static Future<Box<String>> openPostsBox() async {
    return await Hive.openBox<String>(postsBox);
  }

  static Future<void> cachePosts(List<Post> posts) async {
    final box = await openPostsBox();
    // Convert each post to JSON string and store with key as post id.
    for (var post in posts) {
      await box.put(post.id.toString(), PostModel.toJson(post) as String);
    }
  }

  static Future<List<Post>> getCachedPosts() async {
    final box = await openPostsBox();
    final posts = <Post>[];
    for (var key in box.keys) {
      final postJson = box.get(key);
      if (postJson != null) {
        posts.add(PostModel.fromJson(postJson as Map<String, dynamic>));
      }
    }
    return posts;
  }
}