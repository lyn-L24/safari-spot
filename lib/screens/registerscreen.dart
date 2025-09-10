import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:safarispot/utility/constants/constant.dart' as constants;
import 'package:shared_preferences/shared_preferences.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _loading = false;

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    try {
      final response = await http.post(
        Uri.parse('http://10.0.2.2:8000/api/register'), // update to your backend URL
        body: {
          'name': _nameController.text,
          'email': _emailController.text,
          'password': _passwordController.text,
          'password_confirmation': _confirmController.text,
        },
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 201 && data['token'] != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('token', data['token']);
        await prefs.setString('user', jsonEncode(data['user']));

        if (!mounted) return;
        Navigator.pushReplacementNamed(context, '/explore');
      } else {
        _showError(data['errors']?.toString() ?? 'Registration failed');
      }
    } catch (e) {
      _showError('Error: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Icon(Icons.pets,color: constants.mainColor, size: 100),
              SizedBox(height: 40),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'User Name',
                  prefixIcon: Icon(Icons.pets, color: constants.mainColor, size: 21,)
                  ),
                validator: (val) => val!.isEmpty ? 'Enter name' : null,
              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(labelText: 'Email',
                prefixIcon: Icon(
                  Icons.email,
                  color: constants.mainColor,
                  size: 21,
                ),),
                validator: (val) => val!.isEmpty ? 'Enter email' : null,
              ),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(labelText: 'Password',
                  prefixIcon: Icon(
                  Icons.password,
                  color: constants.mainColor,
                  size: 21,
                ),
                ),
                obscureText: true,
                validator: (val) =>
                    val!.length < 8 ? 'Password must be at least 8 chars' : null,
              ),
              TextFormField(
                controller: _confirmController,
                decoration:
                    InputDecoration(labelText: 'Confirm Password',
                      prefixIcon: Icon(
                  Icons.password,
                  color: constants.mainColor,
                  size: 21,)
                  ),
                obscureText: true,
                validator: (val) =>
                    val != _passwordController.text ? 'Passwords do not match' : null,
              ),
              const SizedBox(height: 20),
              _loading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _register, child: const Text('Register')),
            ],
          ),
        ),
      ),
    );
  }
}
