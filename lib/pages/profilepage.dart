import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _nameController = TextEditingController();
  File? _newPhoto;
  String? _username;
  DateTime? _lastChanged;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  // ✅ Load saved profile from SharedPreferences
  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _username = prefs.getString('username');
      _lastChanged = prefs.getString('lastChanged') != null
          ? DateTime.tryParse(prefs.getString('lastChanged')!)
          : null;
      final photoPath = prefs.getString('photoPath');
      if (photoPath != null && File(photoPath).existsSync()) {
        _newPhoto = File(photoPath);
      }
      _nameController.text = _username ?? '';
    });
  }

  // ✅ Pick new profile picture
  Future<void> _pickImage() async {
    final pickedFile =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _newPhoto = File(pickedFile.path);
      });

      // Save photo path
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('photoPath', pickedFile.path);
    }
  }

  // ✅ Save username + last changed date
  Future<void> _updateProfile() async {
    if (_nameController.text.isNotEmpty) {
      final prefs = await SharedPreferences.getInstance();
      setState(() {
        _username = _nameController.text;
        _lastChanged = DateTime.now();
      });

      await prefs.setString('username', _username!);
      await prefs.setString('lastChanged', _lastChanged!.toIso8601String());

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // ✅ white background
      appBar: AppBar(
        leading:Icon(Icons.pets) ,
        title: const Text('My Profile'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // ✅ Profile Picture
            GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 55,
                backgroundColor: Colors.grey[300],
                backgroundImage: _newPhoto != null
                    ? FileImage(_newPhoto!)
                    : const AssetImage('assets/default_avatar.png')
                        as ImageProvider,
                child: const Align(
                  alignment: Alignment.bottomRight,
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.edit, size: 20),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ✅ Username field
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            // ✅ Show current username & last changed
            if (_username != null)
              Column(
                children: [
                  Text(
                    "Current username: $_username",
                    style: const TextStyle(fontSize: 16),
                  ),
                  if (_lastChanged != null)
                    Text(
                      "Last changed: ${_lastChanged!.toLocal()}",
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                ],
              ),

            const SizedBox(height: 30),

            // ✅ Save button
            ElevatedButton.icon(
              onPressed: _updateProfile,
              icon: const Icon(Icons.save),
              label: const Text('Update Profile'),
            ),

            const Spacer(),

            // ✅ Sign out button (dummy for now)
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Signed out (demo only)')),
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('Sign Out'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
