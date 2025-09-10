import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    // wait 4 seconds for the splash animation
    await Future.delayed(const Duration(seconds: 3));

    bool isLoggedIn = false;
    try {
      final prefs = await SharedPreferences.getInstance();
      isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    } catch (e) {
      // If SharedPreferences fails for any reason, treat as not logged in
      isLoggedIn = false;
      // optional: print('SP error: $e');
    }

    if (!mounted) return; // guard in case widget was disposed

    if (isLoggedIn) {
      Navigator.pushReplacementNamed(context, '/explore');
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    // simple splash UI — replace styling to match your app
    return Scaffold(
      backgroundColor: const Color.fromRGBO(49, 114, 82, 1),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.pets, color: Colors.white, size: 100),
            SizedBox(height: 20),
            Text('Safari Spot', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 24),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
