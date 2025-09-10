import 'package:flutter/material.dart'; 

class PinsPage extends StatefulWidget {
  const PinsPage({super.key});

  @override
  State<PinsPage> createState() => _PinsPageState();
}

class _PinsPageState extends State<PinsPage> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox(
        child: Text("Pins Page"),
      ),
    );
  }
}
/*
class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  String email = '', password = '';
  bool loading = false;

  void login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => loading = true);

    final res = await ApiService.login(email, password);

    if (res.containsKey('token')) {
      await StorageService.saveUser(res['token'], res['user']);
      Navigator.pushReplacementNamed(context, '/explore');
    } else {
      final error = res['errors'] ?? res['message'];
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.toString())));
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Email'),
                onChanged: (v) => email = v,
                validator: (v) => v!.isEmpty ? "Enter email" : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Password'),
                obscureText: true,
                onChanged: (v) => password = v,
                validator: (v) => v!.length < 8 ? "Min 8 characters" : null,
              ),
              SizedBox(height: 20),
              loading
                  ? CircularProgressIndicator()
                  : ElevatedButton(onPressed: login, child: Text("Login")),
            ],
          ),
        ),
      ),
    );
  }
}
*/