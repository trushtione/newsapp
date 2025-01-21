import 'package:flutter/material.dart';
import 'package:very_good_analysis/very_good_analysis.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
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

void main() async {
  
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Splash_Screen(),
    );
  }
}