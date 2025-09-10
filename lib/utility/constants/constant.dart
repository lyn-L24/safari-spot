import 'dart:ui';

import 'package:latlong2/latlong.dart';
import 'package:safarispot/models/safari_items.dart';
final Color mainColor = Color.fromRGBO(49, 114, 82, 1);


final List<SafariItem> safariItems = [
  SafariItem(name:'Tsavo East', image:'assets/images/elephant.jpg', coords: LatLng(-2.7966, 38.7766)),
  SafariItem(name:'Maasai Mara', image:'assets/images/buffalo.jpg', coords: LatLng(-1.4061, 35.0220)),
  SafariItem(name:'Amboseli', image:'assets/images/lion.jpg', coords: LatLng(-2.6520, 37.2600)),
  SafariItem(name:'Nairobi NP', image:'assets/images/leopard.jpg', coords: LatLng(-1.3733, 36.8588)),
  SafariItem(name:'Samburu', image:'assets/images/rhino.jpg', coords: LatLng(0.5314, 37.5282)),
];


final List<Map<String, dynamic>> safariLocations = [
  {
    'title': 'Maasai Mara National Reserve',
    'coords': LatLng(-1.4061, 35.0131),
  },
  {
    'title': 'Amboseli National Park',
    'coords': LatLng(-2.6484, 37.2605),
  },
  {
    'title': 'Tsavo East National Park',
    'coords': LatLng(-3.3069, 38.7765),
  },
  {
    'title': 'Lake Nakuru National Park',
    'coords': LatLng(-0.3667, 36.0833),
  },
];

