import 'package:equatable/equatable.dart';

class Post extends Equatable {
  final int id;
  final int userId;
  final String title;
  final String body;
  final DateTime date;
  final List<Media> media;
  final int likes;
  final int comments;

  const Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.date,
    this.media = const [],
    this.likes = 0,
    this.comments = 0,
  });

  @override
  List<Object?> get props => [id, userId, title, body, date, media, likes, comments];
}

class Media extends Equatable {
  final int id;
  final String url;
  final MediaType type;

  const Media({
    required this.id,
    required this.url,
    required this.type,
  });

  @override
  List<Object?> get props => [id, url, type];
}

enum MediaType {
  image,
  video,
}