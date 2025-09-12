import 'package:flutter/material.dart';
import 'package:kaefci/splash_screen.dart';
import 'pages/camera_selfie.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KFC App',
      debugShowCheckedModeBanner: false,
      home:const SplashScreen(),
    );
  }
}
