import 'package:flutter/material.dart';
import 'package:news_app/features/presentation/auth/firebase_options.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/presentation/views/home_page.dart';
import 'package:very_good_analysis/very_good_analysis.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:news_app/features/presentation/auth/auth.dart';
import 'package:news_app/features/presentation/Widgets/widget_tree.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:news_app/features/presentation/views/splash_screen.dart';
import 'package:news_app/features/presentation/views/login_screen.dart';
import 'package:news_app/features/presentation/views/signup_screen.dart';
import 'package:news_app/features/presentation/views/forgotpassword_screen.dart';
import 'package:news_app/features/presentation/views/reset_password_screen.dart';
import 'package:news_app/features/presentation/views/verification_screen.dart';
import 'package:news_app/features/presentation/views/congratulations_screen.dart';
import 'package:news_app/features/presentation/views/select_country_screen.dart';
import 'package:news_app/features/presentation/views/choosetopics_screen.dart';
import 'package:news_app/features/presentation/views/fillprofile_screen.dart';
import 'package:news_app/features/presentation/views/newssource_screen.dart';
import 'package:news_app/features/presentation/views/onboarding_screen.dart';
import 'package:news_app/features/presentation/views/bookmark_page.dart';
import 'package:news_app/features/presentation/views/explore_page.dart';
import 'package:news_app/features/presentation/views/search_by_topics_page.dart';
import 'package:news_app/features/presentation/views/authprofile_page.dart';
import 'package:news_app/features/presentation/views/editprofile_page.dart';
import 'package:news_app/features/presentation/views/create_news_page.dart';
import 'package:news_app/features/presentation/views/settings_page.dart';
import 'package:news_app/features/presentation/views/authorprofile1_page.dart';
import 'package:news_app/features/presentation/views/comment_page.dart';
import 'package:news_app/features/presentation/views/detailsnews_page.dart';
import 'package:news_app/features/presentation/views/search_by_author_page.dart';
import 'package:news_app/features/presentation/views/search_by_topics_page.dart';
import 'package:news_app/features/presentation/views/search_by_news_page.dart';
import 'package:news_app/features/presentation/views/notification_page.dart';
import 'package:news_app/features/presentation/views/trending_page.dart';
import 'package:equatable/equatable.dart';
import 'package:news_app/features/presentation/blocs/article_list/remote_article_event.dart';
import 'package:news_app/features/presentation/blocs/article_list/remote_article_state.dart';
import 'package:news_app/features/presentation/blocs/article_list/remote_article_bloc.dart';
import 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_bloc.dart';
import 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_event.dart';
import 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_state.dart';

void main() async {
  
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  options : DefaultFirebaseOptions.currentPlatform;
  runApp(const MyApp(
    // MultiBlocProvider(
    //   providers: [
    //     BlocProvider(create: (context) => NewsBloc()), 
    //   ],
    //   child: MyApp(),
    // ),
  ));}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
      return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => NewsBloc()), 
        BlocProvider(create: (context) => BookmarkBloc()..add(FetchBookmarkedNews())),
      ],
        child: MaterialApp(
          theme: ThemeData(
            primarySwatch: Colors.blue,
          ),
          debugShowCheckedModeBanner: false,
          darkTheme: ThemeData.dark(),
          themeMode: ThemeMode.system,
          home: Bookmark_Page(),
        ),
      );
    }
}