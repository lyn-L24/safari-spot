import 'package:flutter/material.dart';
import 'package:safarispot/widgets/safaricard.dart';
import 'package:safarispot/utility/constants/constant.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Safari Spot"),
        backgroundColor: mainColor,
      ),
      body: ListView.builder(
        itemCount: safariItems.length,
        itemBuilder: (context, index) {
          return SafariCard(safari: safariItems[index]);
        },
      ),
    );
  }
}
