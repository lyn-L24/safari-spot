import 'package:latlong2/latlong.dart';

class SafariItem {
  String name;
  String image;
  LatLng coords;
  bool isFavorite;
  SafariItem({required this.name, required this.image, required this.coords, this.isFavorite = false});
}