import 'package:flutter/material.dart';

class LikedProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _likedSafaris = [];

  List<Map<String, dynamic>> get likedSafaris => _likedSafaris;

  /// Add or remove safari
  void toggleLike(Map<String, dynamic> safari) {
    final exists = _likedSafaris.any((item) => item['title'] == safari['title']);
    if (exists) {
      _likedSafaris.removeWhere((item) => item['title'] == safari['title']);
    } else {
      _likedSafaris.add(safari);
    }
    notifyListeners();
  }

  /// Check if safari is liked
  bool isLiked(Map<String, dynamic> safari) {
    return _likedSafaris.any((item) => item['title'] == safari['title']);
  }
}
