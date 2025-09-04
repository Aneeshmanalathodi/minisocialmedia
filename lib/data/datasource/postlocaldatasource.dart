import 'package:hive_flutter/hive_flutter.dart';

class LocalDatabase {
  static Future<void> init() async {
    await Hive.initFlutter();
    // Register adapters
    // Hive.registerAdapter(PostAdapter());
    // Hive.registerAdapter(MediaAdapter());
    // Hive.registerAdapter(UserAdapter());
    // Hive.registerAdapter(CommentAdapter());
    // We'll generate these adapters later.
  }
}