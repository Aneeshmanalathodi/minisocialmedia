import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mini_social_media_feed/core/theme/app_theme.dart';
import 'package:mini_social_media_feed/data/datasources/local/local_database.dart';
import 'package:mini_social_media_feed/data/repositories/post_repository_impl.dart';
import 'package:mini_social_media_feed/domain/repositories/post_repository.dart';
import 'package:mini_social_media_feed/presentation/bloc/feed/feed_bloc.dart';
import 'package:mini_social_media_feed/presentation/pages/feed_page.dart';
import 'package:minisocialmediafeed/core/theme/apptheme.dart';
import 'package:minisocialmediafeed/data/datasource/postdatasource.dart';
import 'package:minisocialmediafeed/data/repositories/postrepositoryimpl.dart';
import 'package:minisocialmediafeed/domain/repositories/postrepository.dart';
import 'package:minisocialmediafeed/presentation/bloc/feedbloc.dart';
import 'package:minisocialmediafeed/presentation/bloc/feedevent.dart';
import 'package:minisocialmediafeed/presentation/pages/feedscreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await LocalDatabase.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final PostRepository postRepository = PostRepositoryImpl(remoteDataSource: null);

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FeedBloc(postRepository: postRepository)
            ..add(FeedInitialEvent()),
        ),
      ],
      child: MaterialApp(
        title: 'Mini Social Media',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const FeedPage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}