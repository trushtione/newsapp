import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:news_app/features/presentation/auth/auth.dart';
import 'package:news_app/features/presentation/views/signup_screen.dart';
import 'package:news_app/features/presentation/views/login_screen.dart';


class WidgetTree extends StatefulWidget{
    const WidgetTree({Key? key}) : super(key: key);


    @override
    State<WidgetTree> createState() => _WidgetTreeState();
}


class _WidgetTreeState extends State<WidgetTree> {
    @override
    Widget build(BuildContext context) {
        return StreamBuilder(
            stream: Auth().authStateChanges,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return const signup_screen();
              } else {
                return const Login_Screen();
              }
            },
        );
    }
}