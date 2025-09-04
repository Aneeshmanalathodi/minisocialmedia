import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:timeago/timeago.dart' as timeago;

import 'package:minisocialmediafeed/domain/entities/postentity.dart';
import 'package:minisocialmediafeed/presentation/bloc/feedbloc.dart';
import 'package:minisocialmediafeed/presentation/bloc/feedevent.dart';
import 'package:minisocialmediafeed/presentation/widgets/media.dart';

class PostItem extends StatelessWidget {
  final Post post;

  const PostItem({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          const SizedBox(height: 8),
          _buildContent(),
          if (post.media.isNotEmpty) ...[
            const SizedBox(height: 8),
            MediaWidget(
              mediaUrl: post.media.first.url,
              mediaType: post.media.first.type,
            ),
          ],
          const SizedBox(height: 8),
          _buildActions(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          backgroundImage: NetworkImage(post.userAvatar),
          radius: 20,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                post.userName,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              Text(
                timeago.format(post.date),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        IconButton(
          icon: const Icon(Icons.more_vert),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildContent() {
    return Text(
      post.body,
      style: const TextStyle(fontSize: 16),
    );
  }

  Widget _buildActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildActionButton(
          icon: post.isLiked ? Icons.favorite : Icons.favorite_border,
          label: '${post.likes}',
          color: post.isLiked ? Colors.red : null,
          onPressed: () {
            context.read<FeedBloc>().add(FeedLikePostEvent(post.id));
          },
        ),
        _buildActionButton(
          icon: Icons.comment,
          label: '${post.comments}',
          onPressed: () {
            _showCommentsBottomSheet(context);
          },
        ),
        _buildActionButton(
          icon: Icons.share,
          label: 'Share',
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    VoidCallback? onPressed,
    Color? color,
  }) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: color),
      label: Text(label),
      style: TextButton.styleFrom(
        foregroundColor: color,
      ),
    );
  }

  void _showCommentsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Comments',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: 5, // Mock comments
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(
                            'https://i.pravatar.cc/150?img=${index + 1}'),
                      ),
                      title: Text('User ${index + 1}'),
                      subtitle: Text('Comment ${index + 1} on this post'),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}