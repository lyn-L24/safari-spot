import 'package:flutter/material.dart';
import 'package:safarispot/widgets/appheader.dart';
import 'package:safarispot/widgets/appsearch.dart';
import 'package:safarispot/widgets/applistview.dart';
import 'package:safarispot/widgets/appbottombar.dart';
import 'package:safarispot/utility/constants/constant.dart' as constants;

class Safarispot extends StatelessWidget {
  const Safarispot({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Center(
            child: Icon(Icons.pets, color: constants.mainColor, size: 30)),
        actions: const [SizedBox(width: 40, height: 40)],
        iconTheme: IconThemeData(color: constants.mainColor),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          AppHeader(),
          SizedBox(height: 10),
          AppSearch(),
          SizedBox(height: 15),
          Expanded(child: AppListView()), // ✅ only this is Expanded
        ],
      ),
      bottomNavigationBar: AppBottomBar(selectedIndex: 0, onItemSelected: (int p1) {  },), // ✅
    );
  }
}
