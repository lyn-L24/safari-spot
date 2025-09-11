// login_page.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
import 'dart:html' as html;
import '../data/services/auth_services.dart';
import '../utility/constants/constant.dart' as constants;

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  String _email = '';
  String _password = '';
  bool _isLoading = false;


  Future<void> _login() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isLoading = true;
      });

      try {
        final result = await AuthService.login(
          email: _email,
          password: _password,
        );

        if (result['success']) {
          Navigator.pushReplacementNamed(context, '/welcome');
        } else {
          _showErrorDialog(result['message']);
        }
      } catch (e) {
        // Handle network or other errors
        _showErrorDialog('An error occurred. Please try again later.');
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Login Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    
  double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(height: 20),
              Icon(Icons.pets, color: constants.mainColor, size: 100),
              SizedBox(height: 20),
              Text(
                'Karibu Safari Spot',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: constants.mainColor,
                ),
              ),
              SizedBox(height: 60),
              // Text(
              //   'Please enter your credentials to login',
              //   style: TextStyle(fontSize: 16, color:  constants.mainColor [600]),
              // ),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Email Field
                    SizedBox(
                      width:screenWidth *2/3,
                      child: TextFormField(
                      keyboardType: TextInputType.emailAddress,
                      
                      style: TextStyle(
                        fontSize: 12.0, // Set your desired font size here
                      ),
                      decoration: InputDecoration(
                        labelText: 'Email Address',
                        
                      labelStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 12.0, // Set your desired font size here
                      ),
                        prefixIcon: Icon(
                          Icons.email,
                          color: constants.mainColor,
                          size: 21,
                        ),
                        
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email address';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        setState(() {
                          _email = value;
                        });
                      },
                    ),
                    ),
                    SizedBox(height: 20),

                    // Password Field
                    SizedBox(
                      width:screenWidth *2/3,
                      child: TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: 'Password',
                         labelStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 12.0, // Set your desired font size here
                      ),
                        prefixIcon: Icon(
                          Icons.lock,
                          color: constants.mainColor,
                          size: 21,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      style: TextStyle(
                        fontSize: 12.0, // Set your desired font size here
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        setState(() {
                          _password = value;
                        });
                        },
                    )),
                    SizedBox(height: 60),

                    // Login Button
                    ElevatedButton(
                      onPressed: _isLoading ? null : _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: constants.mainColor,
                        padding: EdgeInsets.symmetric(
                          vertical: 16.0,
                          horizontal: 80,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      child: _isLoading
                          ? CircularProgressIndicator(color: Colors.white)
                          : Text(
                              'login',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                              ),
                            ),
                    ),
                    SizedBox(height: 10),

                    // Register redirect
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Text("Don't have an account?"),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/register');
                          },
                          child: Text(
                            'Don\'t have an account? ',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/reset-password');
                          },
                          child: Text(
                            'forgot password? ',
                            style: TextStyle(fontSize: 12, color: Colors.amber),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
