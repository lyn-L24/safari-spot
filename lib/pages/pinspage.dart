import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:safarispot/utility/constants/constant.dart';
import 'package:safarispot/widgets/mainlayout.dart';

class PinsPage extends StatefulWidget {
  const PinsPage({super.key});

  @override
  State<PinsPage> createState() => PinsPageState();
}

class PinsPageState extends State<PinsPage> {
  File? _selectedImage;
  final picker = ImagePicker();

  Future<void> pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color.fromARGB(255, 45, 97, 47),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            _selectedImage != null
                ? Image.file(_selectedImage!, height: 100)
                : Container(
                    height: 200,
                    width: double.infinity,
                    color: Colors.grey[300],
                    child: const Center(child: Text("No Image Selected")),
                  ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: pickImage,
              icon: const Icon(Icons.upload),
              label: const Text("Upload Animal Picture"),
              ),
          ],
        ),
      ),
    );
  }
}
