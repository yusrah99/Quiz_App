import 'package:flutter/material.dart';
import 'package:hng1_quiz_app_new/Themes.dart';
import 'package:hng1_quiz_app_new/home.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TechWix Quiz App',
      theme: AppTheme.lightTheme,

      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

