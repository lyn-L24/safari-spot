import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:safarispot/pages/loginpage.dart';
import 'package:safarispot/pages/profilepage.dart';
import 'package:safarispot/pages/reset_password_page.dart';
import 'package:safarispot/pages/splashpage.dart';
import 'package:safarispot/pages/explorepage.dart';
import 'package:safarispot/pages/likedpage.dart';
// import 'package:safarispot/pages/welcomepage.dart';
import 'package:safarispot/providers/liked_provider.dart';
 import 'package:safarispot/screens/loginscreen.dart';
// import 'package:safarispot/pages/loginpage.dart';
import 'package:safarispot/screens/register_page.dart';

void main() {
  runApp(const SafariSpotApp());
}

class SafariSpotApp extends StatelessWidget {
  const SafariSpotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LikedProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Safari Spot',
        theme: ThemeData(primarySwatch: Colors.green),
        initialRoute: '/splash',
        routes: {
          '/splash': (_) => const SplashPage(),
          '/login': (_) => LoginPage(),
          '/register': (_) => RegisterPage(),
          // '/welcome': (_) => WelcomePage(),
          '/explore': (_) => const ExplorePage(),
          '/liked': (_) => const LikedPage(),
          '/profile': (_) => const ProfilePage(),
          '/reset-password': (_) => const RestePasswordPage(),
        },
      ),
    );
  }
}
