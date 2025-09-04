import 'package:equatable/equatable.dart';

// part of 'feed_bloc.dart';

abstract class FeedEvent extends Equatable {
  const FeedEvent();

  @override
  List<Object> get props => [];
}

class FeedInitialEvent extends FeedEvent {}

class FeedLoadMoreEvent extends FeedEvent {}

class FeedRefreshEvent extends FeedEvent {}

class FeedLikePostEvent extends FeedEvent {
  final int postId;

  const FeedLikePostEvent(this.postId);

  @override
  List<Object> get props => [postId];
}