import 'package:minisocialmediafeed/domain/entities/postentity.dart';

class PostModel {
  static Post fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      userId: json['userId'],
      userName: json['userName'],
      userAvatar: json['userAvatar'],
      title: json['title'],
      body: json['body'],
      date: DateTime.parse(json['date']),
      media: (json['media'] as List<dynamic>).map((m) => MediaModel.fromJson(m)).toList(),
      likes: json['likes'] ?? 0,
      comments: json['comments'] ?? 0,
      isLiked: json['isLiked'] ?? false,
    );
  }

  static Map<String, dynamic> toJson(Post post) {
    return {
      'id': post.id,
      'userId': post.userId,
      'userName':post.userName,
      'userAvatar':post.userAvatar,
      'title': post.title,
      'body': post.body,
      'date': post.date.toIso8601String(),
      'media': post.media.map((m) => MediaModel.toJson(m)).toList(),
      'likes': post.likes,
      'comments': post.comments,
      'isLiked':post.isLiked,
    };
  }
}

class MediaModel {
  static Media fromJson(Map<String, dynamic> json) {
    return Media(
      id: json['id'],
      url: json['url'],
      type: MediaType.values.firstWhere((e) => e.toString() == 'MediaType.${json['type']}'),
    );
  }

  static Map<String, dynamic> toJson(Media media) {
    return {
      'id': media.id,
      'url': media.url,
      'type': media.type.toString().split('.').last,
    };
  }
}