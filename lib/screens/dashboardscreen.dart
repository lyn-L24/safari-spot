import 'package:flutter/material.dart';
import 'package:safarispot/data/services/apiservice.dart';
import 'loginscreen.dart';

class DashboardScreen extends StatelessWidget {
  final ApiService api = ApiService();

  void _logout(BuildContext context) async {
    await ApiService.logout();
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        actions: [
          IconButton(onPressed: () => _logout(context), icon: Icon(Icons.logout)),
        ],
      ),
      body: Center(child: Text('Welcome to Dashboard')),
    );
  }
}
