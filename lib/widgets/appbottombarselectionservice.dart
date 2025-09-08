import 'package:flutter/material.dart';

class AppBottomBarSelectionService extends ChangeNotifier {

  String? tabSelection = 'main';

  void setTabSelection(String selection) {
    tabSelection = selection;
    notifyListeners();
  }
}