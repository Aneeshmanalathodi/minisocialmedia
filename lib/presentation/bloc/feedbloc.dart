import 'dart:async';
import 'package:bloc/bloc.dart';
// import 'package:equatable/equatable.dart';
import 'package:minisocialmediafeed/domain/entities/postentity.dart';
import 'package:minisocialmediafeed/domain/repositories/postrepository.dart';
import 'package:minisocialmediafeed/presentation/bloc/feedevent.dart';
import 'package:minisocialmediafeed/presentation/bloc/feedstate.dart';

// part 'feed_event.dart';
// part 'feed_state.dart';

class FeedBloc extends Bloc<FeedEvent, FeedState> {
  final PostRepository postRepository;
  final int postsPerPage = 10;
  int currentPage = 1;
  bool hasReachedMax = false;

  FeedBloc({required this.postRepository}) : super(FeedInitial()) {
    on<FeedInitialEvent>(_onFeedInitial);
    on<FeedLoadMoreEvent>(_onFeedLoadMore);
    on<FeedRefreshEvent>(_onFeedRefresh);
    on<FeedLikePostEvent>(_onFeedLikePost);
  }

  Future<void> _onFeedInitial(
    FeedInitialEvent event,
    Emitter<FeedState> emit,
  ) async {
    emit(FeedLoading());
    try {
      final posts = await postRepository.fetchPosts(currentPage, postsPerPage);
      emit(FeedLoaded(posts: posts, hasReachedMax: false));
      currentPage++;
    } catch (e) {
      emit(FeedError(message: 'Failed to load feed: ${e.toString()}'));
    }
  }

  Future<void> _onFeedLoadMore(
    FeedLoadMoreEvent event,
    Emitter<FeedState> emit,
  ) async {
    if (state is FeedLoaded) {
      final currentState = state as FeedLoaded;
      if (hasReachedMax) return;

      emit(currentState.copyWith(status: FeedStatus.paginating));

      try {
        final newPosts = await postRepository.fetchPosts(currentPage, postsPerPage);
        if (newPosts.isEmpty) {
          hasReachedMax = true;
          emit(currentState.copyWith(hasReachedMax: true));
        } else {
          final allPosts = currentState.posts + newPosts;
          emit(FeedLoaded(posts: allPosts, hasReachedMax: false));
          currentPage++;
        }
      } catch (e) {
        emit(FeedError(message: 'Failed to load more posts: ${e.toString()}'));
      }
    }
  }

  Future<void> _onFeedRefresh(
    FeedRefreshEvent event,
    Emitter<FeedState> emit,
  ) async {
    currentPage = 1;
    hasReachedMax = false;
    add(FeedInitialEvent());
  }

  Future<void> _onFeedLikePost(
    FeedLikePostEvent event,
    Emitter<FeedState> emit,
  ) async {
    if (state is FeedLoaded) {
      final currentState = state as FeedLoaded;
      final postIndex = currentState.posts.indexWhere((post) => post.id == event.postId);
      
      if (postIndex != -1) {
        final updatedPost = currentState.posts[postIndex].copyWith(
          isLiked: !currentState.posts[postIndex].isLiked,
          likes: currentState.posts[postIndex].isLiked
              ? currentState.posts[postIndex].likes - 1
              : currentState.posts[postIndex].likes + 1,
        );

        final updatedPosts = List<Post>.from(currentState.posts);
        updatedPosts[postIndex] = updatedPost;

        // Optimistic update
        emit(currentState.copyWith(posts: updatedPosts));

        try {
          if (updatedPost.isLiked) {
            await postRepository.likePost(event.postId);
          } else {
            await postRepository.unlikePost(event.postId);
          }
        } catch (e) {
          // Revert on error
          final revertedPost = updatedPost.copyWith(
            isLiked: !updatedPost.isLiked,
            likes: updatedPost.isLiked
                ? updatedPost.likes - 1
                : updatedPost.likes + 1,
          );
          
          final revertedPosts = List<Post>.from(updatedPosts);
          revertedPosts[postIndex] = revertedPost;
          
          emit(currentState.copyWith(posts: revertedPosts));
          // Show error snackbar would be better here
        }
      }
    }
  }
}