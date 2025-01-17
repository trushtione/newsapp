import 'package:flutter/material.dart';
import 'package:news_app/splash_page.dart';
import 'package:news_app/loginpage.dart';
import 'package:news_app/signuppage.dart';
import 'package:news_app/forgotpassword.dart';
import 'package:news_app/resetpassword.dart';
import 'package:news_app/verification.dart';
import 'package:news_app/congratulations.dart';
import 'package:news_app/selectcountry.dart';
import 'package:news_app/topics.dart';
import 'package:news_app/profile.dart';
import 'package:news_app/newssource.dart';
import 'package:news_app/onboarding.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:SplashPage(),
    );
  }
}