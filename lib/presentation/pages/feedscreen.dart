import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minisocialmediafeed/presentation/bloc/feedbloc.dart';
import 'package:minisocialmediafeed/presentation/bloc/feedevent.dart';
import 'package:minisocialmediafeed/presentation/widgets/feedlist.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Social Media'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<FeedBloc>().add(FeedRefreshEvent());
            },
          ),
        ],
      ),
      body: const FeedList(),
    );
  }
}