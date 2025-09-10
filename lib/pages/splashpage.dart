import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:safarispot/pages/loginpage.dart';
import 'package:safarispot/pages/explorepage.dart';
import 'package:safarispot/utility/constants/constant.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _startAndNavigate();
  }

  Future<void> _startAndNavigate() async {
    // keep splash visible for 4 seconds
    await Future.delayed(const Duration(seconds: 4));

    bool isLoggedIn = false;
    try {
      final prefs = await SharedPreferences.getInstance();
      isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    } catch (e) {
      // If prefs fail, assume not logged in
      // debugPrint('SharedPreferences error: $e');
      isLoggedIn = false;
    }

    if (!mounted) return;

    if (isLoggedIn) {
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (context) => const ExplorePage()),
      // );
      Navigator.pushReplacementNamed(context, '/explore');
    } else {
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (context) => const LoginPage()),
      // );
        

      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mainColor,
      body: const Center(
        child: Icon(Icons.pets, color: Colors.white, size: 100),
      ),
    );
  }
}

