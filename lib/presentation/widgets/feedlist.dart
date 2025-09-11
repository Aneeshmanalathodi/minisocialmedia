import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:minisocialmediafeed/domain/entities/postentity.dart';
import 'package:minisocialmediafeed/presentation/bloc/feedbloc.dart';
import 'package:minisocialmediafeed/presentation/bloc/feedevent.dart';
import 'package:minisocialmediafeed/presentation/bloc/feedstate.dart';
import 'package:minisocialmediafeed/presentation/widgets/postcard.dart';

class FeedList extends StatefulWidget {
  const FeedList({super.key});

  @override
  State<FeedList> createState() => _FeedListState();
}

class _FeedListState extends State<FeedList> {
  final PagingController<int, Post> _pagingController = 
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      context.read<FeedBloc>().add(FeedLoadMoreEvent());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FeedBloc, FeedState>(
      listener: (context, state) {
        if (state.status == FeedStatus.loaded) {
          _pagingController.appendLastPage(state.posts);
        } else if (state.status == FeedStatus.paginating) {
          // Handle pagination state if needed
        } else if (state.status == FeedStatus.error) {
          _pagingController.error = state.message;
        }
      },
      builder: (context, state) {
        if (state.status == FeedStatus.initial) {
          return const Center(child: CircularProgressIndicator());
        }

        return RefreshIndicator(
          onRefresh: () async {
            context.read<FeedBloc>().add(FeedRefreshEvent());
            _pagingController.refresh();
          },
          child: PagedListView<int, Post>.separated(
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<Post>(
              itemBuilder: (context, post, index) => PostItem(post: post),
              firstPageProgressIndicatorBuilder: (context) =>
                  const Center(child: CircularProgressIndicator()),
              newPageProgressIndicatorBuilder: (context) =>
                  const Center(child: CircularProgressIndicator()),
              noMoreItemsIndicatorBuilder: (context) =>
                  const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(child: Text('No more posts')),
                  ),
              noItemsFoundIndicatorBuilder: (context) =>
                  const Center(child: Text('No posts found')),
            ),
            separatorBuilder: (context, index) => const Divider(height: 1),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }
}