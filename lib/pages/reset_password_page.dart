import 'package:flutter/material.dart';
import 'package:safarispot/utility/constants/constant.dart' as constants;

class RestePasswordPage extends StatefulWidget {
  const RestePasswordPage({super.key});

  @override
  State<RestePasswordPage> createState() => _RestePasswordPageState();
}

class _RestePasswordPageState extends State<RestePasswordPage> {
  final TextEditingController emailController = TextEditingController();
    bool loading = false;

  void resetPassword() {
    setState(() {
      loading = true;
    });
    // Implement your login API logic here
    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        loading = false;
      });
      // Navigator.pushReplacementNamed(context, '/explore');
    });
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.pets, color: constants.mainColor, size: 100),
            SizedBox(height: 40),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
                prefixIcon: Icon(
                  Icons.email,
                  color: constants.mainColor,
                  size: 21,
                ),
              ),
            ),
            SizedBox(height: 10),
           
            SizedBox(height: 20),
            loading
                ? CircularProgressIndicator()
                : Column(
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: constants.mainColor,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: resetPassword,
                        child: Text("reset password"),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacementNamed(
                                context,
                                '/login',
                              );
                            },
                            child: Text(
                              "back to login",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacementNamed(
                                context,
                                '/reset-password',
                              );
                            },
                            child: Text(
                              "forgot password?",
                              style: TextStyle(
                                color: Colors.amber,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}