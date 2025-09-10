import 'dart:io';
import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // final user = FirebaseAuth.instance.currentUser;
  final _nameController = TextEditingController();
  File? _newPhoto;

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _newPhoto = File(pickedFile.path);
      });
    }
  }
/*
  Future<void> _updateProfile() async {
    if (_nameController.text.isNotEmpty) {
      await user!.updateDisplayName(_nameController.text);
    }
    if (_newPhoto != null) {
      // TODO: Upload image to Firebase Storage & update user photoURL
      // For now, this is only local preview
    }
    await user!.reload();
    setState(() {}); // Refresh UI
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated successfully')),
    );
  }

  Future<void> _signOut() async {
    await FirebaseAuth.instance.signOut();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Signed out successfully')),
    );
  }

  */

  @override
  Widget build(BuildContext context) {
    // if (user == null) {
    //   return const Scaffold(
    //     body: Center(child: Text('No user signed in')),
    //   );
    // }

    // _nameController.text = user!.displayName ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 50,
                backgroundImage:/* _newPhoto != null
                    ? FileImage(_newPhoto!)
                    : (user.photoURL != null
                        ? NetworkImage(user!.photoURL!)
                        :  */const AssetImage('assets/default_avatar.png')) ,
                // child: const Align(
                //   alignment: Alignment.bottomRight,
                //   child: CircleAvatar(
                //     radius: 15,
                //     backgroundColor: Colors.white,
                //     child: Icon(Icons.edit, size: 18),
                //   ),
                // ),
              ),
          //  ),
            const SizedBox(height: 20),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            const SizedBox(height: 10),
            Text(
             /* user!.email ?? */ 'No email available',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: (){},// _updateProfile,
              icon: const Icon(Icons.save),
              label: const Text('Update Profile'),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: (){},//_signOut,
              icon: const Icon(Icons.logout),
              label: const Text('Sign Out'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}