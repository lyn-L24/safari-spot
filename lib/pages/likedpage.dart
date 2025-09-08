import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:provider/provider.dart';
import '../providers/safari_provider.dart';

class LikedPage extends StatelessWidget {
  const LikedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final safariProvider = Provider.of<SafariProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Liked Safaris')),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('Liked Safaris', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          ...safariProvider.likedSafaris.map((safari) => ListTile(
                leading: Image.asset(safari.imageAsset, width: 50, fit: BoxFit.cover),
                title: Text(safari.name),
                subtitle: Text(safari.location),
              )),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('Alerts', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          ...safariProvider.alertedSafaris.map((safari) => ListTile(
                leading: Image.asset(safari.imageAsset, width: 50, fit: BoxFit.cover),
                title: Text(safari.name),
                subtitle: const Text('Alert sent'),
              )),
        ],
      ),
    );
  }
}