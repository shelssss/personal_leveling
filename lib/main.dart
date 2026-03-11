import 'package:flutter/material.dart';
import 'package:personal_leveling/bottomBar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personal Leveling',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
       
      ),
      home: Home(),
    );
  }
}




