import 'package:flutter/material.dart';
import 'package:news_app/firebase_options.dart';
import 'package:news_app/views/home_page.dart';
import 'package:very_good_analysis/very_good_analysis.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:news_app/auth.dart';
import 'package:news_app/widget_tree.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:news_app/views/splash_screen.dart';
import 'package:news_app/views/login_screen.dart';
import 'package:news_app/views/signup_screen.dart';
import 'package:news_app/views/forgotpassword_screen.dart';
import 'package:news_app/views/reset_password_screen.dart';
import 'package:news_app/views/verification_screen.dart';
import 'package:news_app/views/congratulations_screen.dart';
import 'package:news_app/views/select_country_screen.dart';
import 'package:news_app/views/choosetopics_screen.dart';
import 'package:news_app/views/fillprofile_screen.dart';
import 'package:news_app/views/newssource_screen.dart';
import 'package:news_app/views/onboarding_screen.dart';
import 'package:news_app/views/bookmark_page.dart';
import 'package:news_app/views/explore_page.dart';
import 'package:news_app/views/search_by_topics_page.dart';
import 'package:news_app/views/authprofile_page.dart';
import 'package:news_app/views/editprofile_page.dart';
import 'package:news_app/views/create_news_page.dart';
import 'package:news_app/views/settings_page.dart';
import 'package:news_app/views/authorprofile1_page.dart';
import 'package:news_app/views/comment_page.dart';
import 'package:news_app/views/detailsnews_page.dart';
import 'package:news_app/views/search_by_author_page.dart';
import 'package:news_app/views/search_by_topics_page.dart';
import 'package:news_app/views/search_by_news_page.dart';
import 'package:news_app/views/notification_page.dart';
import 'package:news_app/views/trending_page.dart';
void main() async {
  
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  options : DefaultFirebaseOptions.currentPlatform;
  runApp(const MyApp());}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      debugShowCheckedModeBanner: false,
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      home: author_profile_page(),
    );  }
}