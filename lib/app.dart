import 'package:flutter/material.dart';
import 'package:safarispot/pages/splashpage.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Safari Spot',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color.fromRGBO(49, 114, 82, 1),
      ),
      home: const SplashPage(),
    );
  }
}
