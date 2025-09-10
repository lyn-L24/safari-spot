import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapCard extends StatelessWidget {
  /// Use `location` (LatLng) when creating the card.
  final LatLng location;

  /// Optional title to show on the card.
  final String? title;

  /// Whether the item is currently favorited.
  final bool isFavorite;

  /// Called when the favorite (heart) is tapped.
  final VoidCallback onFavoriteTap;

  /// Optional tap for the whole card.
  final VoidCallback? onTap;

  const MapCard({
    super.key,
    required this.location,
    this.title,
    required this.isFavorite,
    required this.onFavoriteTap,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final displayTitle = title ?? '';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 180,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Stack(
          children: [
            // Map background (non-interactive inside list)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: FlutterMap(
                options: MapOptions(
                  // onTap: (){},
                  // crs: 12,
                  // interactiveFlags: InteractiveFlag.none, // static map inside list
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                    subdomains: const ['a', 'b', 'c'],
                    userAgentPackageName: 'com.example.safarispot',
                  ),
                  // Using MarkerLayerWidget (flutter_map 4.x+)
                  /*MarkerLayerWidget(
                    markerOptions: MarkerLayerOptions(
                      markers: [
                        Marker(
                          point: location,
                          width: 36,
                          height: 36,
                          builder: (context) => const Icon(
                            Icons.location_on,
                            color: Colors.red,
                            size: 32,
                          ),
                        ),
                      ],
                    ),
                  ), */
                ],
              ),
            ),

            // Title
            if (displayTitle.isNotEmpty)
              Positioned(
                left: 12,
                top: 12,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white70,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    displayTitle,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),

            // Favorite button
            Positioned(
              bottom: 12,
              right: 12,
              child: GestureDetector(
                onTap: onFavoriteTap,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : Colors.grey,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
