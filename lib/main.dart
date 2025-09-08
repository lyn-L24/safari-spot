import 'package:flutter/material.dart';
import 'package:safarispot/pages/splashpage.dart';
import 'providers/safari_provider.dart';
import 'pages/explorepage.dart';
import 'pages/likedpage.dart';



class SafariSpotApp extends StatelessWidget {
  const SafariSpotApp({super.key});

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

class UserModel {
  final String username;
  final String email;

  UserModel({required this.username, required this.email});
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const ExplorePage(),
    );
  }

}
