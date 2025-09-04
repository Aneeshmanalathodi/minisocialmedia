import 'package:equatable/equatable.dart';

import 'package:minisocialmediafeed/domain/entities/postentity.dart';

// part of 'feed_bloc.dart';

enum FeedStatus { initial, loading, loaded, paginating, error }

class FeedState extends Equatable {
  final FeedStatus status;
  final List<Post> posts;
  final bool hasReachedMax;
  final String message;

  const FeedState({
    this.status = FeedStatus.initial,
    this.posts = const [],
    this.hasReachedMax = false,
    this.message = '',
  });

  FeedState copyWith({
    FeedStatus? status,
    List<Post>? posts,
    bool? hasReachedMax,
    String? message,
  }) {
    return FeedState(
      status: status ?? this.status,
      posts: posts ?? this.posts,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      message: message ?? this.message,
    );
  }

  @override
  List<Object> get props => [status, posts, hasReachedMax, message];
}

class FeedInitial extends FeedState {
  const FeedInitial() : super(status: FeedStatus.initial);
}

class FeedLoading extends FeedState {
  const FeedLoading() : super(status: FeedStatus.loading);
}

class FeedLoaded extends FeedState {
  const FeedLoaded({required List<Post> posts, required bool hasReachedMax})
      : super(status: FeedStatus.loaded, posts: posts, hasReachedMax: hasReachedMax);
}

class FeedError extends FeedState {
  const FeedError({required String message})
      : super(status: FeedStatus.error, message: message);
}