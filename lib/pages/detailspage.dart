import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:safarispot/data/models/safarimodel.dart';
// import 'package:safarispot/data/services/safariservice.dart';

class DetailsPage extends StatefulWidget {
  final Safari safari;
  const DetailsPage({super.key, required this.safari});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  // final SafariService safariService = SafariService();
  File? _alertImage;

  Future<void> _pickAlertImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _alertImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _sendAlert() async {
    if (_alertImage != null) {
      /*await safariService.sendAlert(
        safariId: widget.safari.id,
        imageFile: _alertImage!,
        message: 'Wildlife alert!',
      )*/;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Alert sent')));
      setState(() {
        _alertImage = null;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select an image')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final safari = widget.safari;
    return Scaffold(
      appBar: AppBar(
        title: Text(safari.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: (){} //safariService.toggleLike(safari.id),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            safari.imageAsset != null ? Image.network(safari.imageAsset) : const Icon(Icons.image, size: 150),
            const SizedBox(height: 16),
            Text(safari.description),
            const SizedBox(height: 16),
            Text('What to Expect: ${safari.whatToExpect}'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: safari.activities.map((a) => Chip(label: Text(a))).toList(),
            ),
            const SizedBox(height: 24),
            _alertImage != null
                ? Image.file(_alertImage!, height: 120)
                : const Text('No alert image selected'),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _pickAlertImage,
              icon: const Icon(Icons.upload),
              label: const Text('Select Alert Image'),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _sendAlert,
              icon: const Icon(Icons.warning),
              label: const Text('Send Alert'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}