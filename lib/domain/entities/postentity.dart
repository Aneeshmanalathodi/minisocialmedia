import 'package:equatable/equatable.dart';

class Post extends Equatable {
  final int id;
  final int userId;
  final String userName;
  final String userAvatar;
  final String title;
  final String body;
  final DateTime date;
  final List<Media> media;
  final int likes;
  final int comments;
  final bool isLiked;

  const Post({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.title,
    required this.body,
    required this.date,
    this.media = const [],
    this.likes = 0,
    this.comments = 0,
    this.isLiked = false
  });

  @override
  List<Object?> get props => [id, userId,userName,userAvatar, title, body, date, media, likes, comments,isLiked];

  copyWith({required bool isLiked, required int likes}) {}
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