import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../data/services/auth_services.dart';
import 'package:image_picker/image_picker.dart';
import '../utility/constants/constant.dart' as constants;
import 'dart:io';
import 'package:universal_html/html.dart' as html;
import 'package:flutter/foundation.dart' show kIsWeb;

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _email = '';
  String _password = '';
  String _confirmPassword = '';
  bool _isLoading = false;
  final ImagePicker _picker = ImagePicker();
  
  // Combined photo data structure
  XFile? _selectedPhoto;
  Uint8List? _photoBytes;
  
  Future<void> _pickImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );
      
      if (pickedFile != null) {
        // Store the XFile reference
        _selectedPhoto = pickedFile;
        
        // Read the bytes regardless of platform
        final bytes = await pickedFile.readAsBytes();
        
        setState(() {
          _photoBytes = bytes;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to pick image: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  bool get hasPhoto => _photoBytes != null;

  Widget _buildPhotoPreview() {
    if (!hasPhoto) {
      return Icon(
        Icons.add_a_photo,
        size: 20,
        color:  constants.mainColor ,
      );
    }

    return ClipOval(
      child: Image.memory(
        _photoBytes!,
        width: 80,
        height: 80,
        fit: BoxFit.cover,
      ),
    );
  }

  void _submitForm() async {
    if (_formKey.currentState?.validate() ?? false) {
      if (!hasPhoto) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Please select a profile photo'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
      
      setState(() => _isLoading = true);
      
      try {
        // Send just the bytes instead of a Map
        final result = await AuthService.register(
          name: _name,
          email: _email,
          password: _password,
          passwordConfirmation: _confirmPassword,
          userPhoto: _photoBytes!, // Send just the bytes
        );

        if (result['success']) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Registration successful!'),
              backgroundColor: Colors.white,
            ),
          );
          Navigator.pushReplacementNamed(context, '/welcome');
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(result['message']),
              backgroundColor: Colors.red,
            ),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('An error occurred. Please try again later.'),
            backgroundColor: Colors.red,
          ),
        );
      } finally {
        setState(() => _isLoading = false);
      }
    }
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
              
              SizedBox(height: 20),
              
              
              // Profile Photo Section
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    shape: BoxShape.circle,
                    border: Border.all(color:  constants.mainColor , width: 2),
                  ),
                  child: _buildPhotoPreview(),
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Tap to add profile photo',
                style: TextStyle(color:  constants.mainColor ),
              ),
              SizedBox(height: 20),

              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Name Field
                    SizedBox(
                      width:screenWidth *2/3,
                      child: TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Name',
                        labelStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 12.0, // Set your desired font size here
                      ),
                        prefixIcon: Icon(Icons.person, color:  constants.mainColor, size: 21, ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                      onChanged: (value) => setState(() => _name = value),
                    ),),
                    SizedBox(height: 20),

                    // Email Field
                    TextFormField(
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: 'Email Address',
                        labelStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 12.0, // Set your desired font size here
                      ),
                        prefixIcon: Icon(Icons.email, color:  constants.mainColor, size: 21),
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
                      onChanged: (value) => setState(() => _email = value),
                    ),
                    SizedBox(height: 20),

                    // Password Fields
                    TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        labelStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 12.0, // Set your desired font size here
                      ),
                        prefixIcon: Icon(Icons.password, color:  constants.mainColor, size: 21, ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 8) {
                          return 'Password must be at least 8 characters';
                        }
                        return null;
                      },
                      onChanged: (value) => setState(() => _password = value),
                    ),
                    SizedBox(height: 20),

                    TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: 'Confirm Password',
                        labelStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 12.0, // Set your desired font size here
                      ),
                        prefixIcon: Icon(Icons.lock, color:  constants.mainColor, size: 21,),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your password';
                        }
                        if (value != _password) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                      onChanged: (value) => setState(() => _confirmPassword = value),
                    ),
                    SizedBox(height: 30),

                    // Register Button
                    ElevatedButton(
                      onPressed: _isLoading ? null : _submitForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:  constants.mainColor ,
                        padding: EdgeInsets.symmetric(
                          horizontal: 80,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      child: _isLoading
                          ? CircularProgressIndicator(color: Colors.white)
                          : Text('Register', style: TextStyle(fontSize: 12, color: Colors.white)),
                    ),
                    SizedBox(height: 10),

                    // Login redirect
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [ 
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/login');
                          },
                          child: Text('back to login', style: TextStyle(fontSize: 12, color: Colors.grey)),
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