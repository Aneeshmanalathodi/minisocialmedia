import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:minisocialmediafeed/core/theme/apptheme.dart';
import 'package:minisocialmediafeed/data/datasource/postdatasource.dart' show LocalDatabase;
import 'package:minisocialmediafeed/data/datasource/remotedata.dart';

import 'package:minisocialmediafeed/data/repositories/postrepositoryimpl.dart';
import 'package:minisocialmediafeed/domain/repositories/postrepository.dart';
import 'package:minisocialmediafeed/presentation/bloc/feedbloc.dart';
import 'package:minisocialmediafeed/presentation/bloc/feedevent.dart';
import 'package:minisocialmediafeed/presentation/pages/feedscreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await LocalDatabase.init();

  final remoteDataSource = RemoteDataSource(); 
  final postRepository = PostRepositoryImpl(remoteDataSource: remoteDataSource);

  runApp(MyApp(postRepository: postRepository));
}

class MyApp extends StatelessWidget {
  final PostRepository postRepository;

  const MyApp({super.key,required this.postRepository});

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
        home: const FeedPage(), // Make sure FeedScreen is implemented
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}