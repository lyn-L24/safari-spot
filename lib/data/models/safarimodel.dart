// lib/models/safarimodel.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class Safari {
  final String id;
  final String name;
  final String location;
  final String description;
  final String imageAsset; // can be local asset path OR Storage URL
  final String whatToExpect;
  final List<String> activities;
  final double latitude;
  final double longitude;

  Safari({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.imageAsset,
    required this.whatToExpect,
    required this.activities,
    required this.latitude,
    required this.longitude,
  });

  /// Factory that matches how SafariService calls it: Safari.fromDoc(doc)
  factory Safari.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? <String, dynamic>{};

    // parse activities robustly (can be List<dynamic> from Firestore)
    List<String> parseActivities(dynamic raw) {
      if (raw == null) return <String>[];
      if (raw is List) {
        return raw.map((e) => e?.toString() ?? '').where((s) => s.isNotEmpty).toList();
      }
      // if stored as comma-separated string
      if (raw is String) {
        return raw.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
      }
      return <String>[];
    }

    double parseDouble(dynamic v) {
      if (v == null) return 0.0;
      if (v is num) return v.toDouble();
      final parsed = double.tryParse(v.toString());
      return parsed ?? 0.0;
    }

    return Safari(
      id: doc.id,
      name: (data['name'] ?? '') as String,
      location: (data['location'] ?? '') as String,
      description: (data['description'] ?? '') as String,
      imageAsset: (data['imageAsset'] ?? '') as String,
      whatToExpect: (data['whatToExpect'] ?? '') as String,
      activities: parseActivities(data['activities']),
      latitude: parseDouble(data['latitude']),
      longitude: parseDouble(data['longitude']),
    );
  }

  /// optional constructor if you want to create Safari from a plain map + id
  factory Safari.fromMapWithId(Map<String, dynamic> map, String id) {
    return Safari.fromDoc(
      // create a fake DocumentSnapshot isn't trivial; prefer using fromDoc or fromMap in your service
      // but we keep this available for other usage
      // For convenience, convert it with an ad-hoc DocumentSnapshot wrapper if needed.
      throw UnimplementedError('Use fromDoc(DocumentSnapshot) or fromMapWithId via your service.'),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'location': location,
      'description': description,
      'imageAsset': imageAsset,
      'whatToExpect': whatToExpect,
      'activities': activities,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
