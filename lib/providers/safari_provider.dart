import 'package:flutter/foundation.dart';
import '../models/safaries.dart';

class SafariProvider extends ChangeNotifier {
  final List<safari> _likedSafaris = [];
  final List<Safari> _alertedSafaris = [];

  List<Safari> get likedSafaris => _likedSafaris;
  List<Safari> get alertedSafaris => _alertedSafaris;

  void toggleLike(Safari safari) {
    if (_likedSafaris.contains(safari)) {
      _likedSafaris.remove(safari);
    } else {
      _likedSafaris.add(safari);
    }
    notifyListeners();
  }

  void sendAlert(Safari safari) {
    if (!_alertedSafaris.contains(safari)) {
      _alertedSafaris.add(safari);
      if (!_likedSafaris.contains(safari)) {
        _likedSafaris.add(safari); // Alerts also go to liked list
      }
    }
    notifyListeners();
  }

  bool isLiked(Safari safari) => _likedSafaris.contains(safari);
  bool isAlerted(Safari safari) => _alertedSafaris.contains(safari);
}
