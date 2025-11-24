import 'package:flutter/material.dart';
import 'package:tuniauto/pages/login_page.dart';
import 'vendre.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TuniAuto',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const LoginPage(),
      // Pour tester directement la home page :
      // home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}