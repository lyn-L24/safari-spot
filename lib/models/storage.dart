

class LikedItem {
  final String name;
  final String imagePath;

  LikedItem({required this.name, required this.imagePath});
}

class LikedStorage {
  static List<LikedItem> likedItems = [];

  static get likedSafaris => null;
}

