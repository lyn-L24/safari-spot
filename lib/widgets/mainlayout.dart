import 'package:flutter/material.dart';
import 'package:safarispot/widgets/appheader.dart';
import 'package:safarispot/widgets/appbottombar.dart';

class MainLayout extends StatelessWidget {
  final int selectedIndex;
  final Widget content;

  const MainLayout({super.key, required this.selectedIndex, required this.content});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppHeader(), 
      ),
      body: content,
      bottomNavigationBar: AppBottomBar(selectedIndex: selectedIndex, onItemSelected: (int p1) {  },), // ✅ Bottom bar
    );
  }
}
