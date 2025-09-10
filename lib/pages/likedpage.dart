import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:safarispot/providers/liked_provider.dart'; 
import 'package:safarispot/widgets/mapcard.dart';

class LikedPage extends StatelessWidget {
  const LikedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final likedProvider = Provider.of<LikedProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Liked Safaris')),
      body: likedProvider.likedSafaris.isEmpty
          ? const Center(child: Text('No liked safaris yet'))
          : ListView.builder(
              itemCount: likedProvider.likedSafaris.length,
              itemBuilder: (context, index) {
                final safari = likedProvider.likedSafaris[index];
                return MapCard(
                  location: safari['coords'],
                  title: safari['title'],
                  isFavorite: true,
                  onFavoriteTap: () {
                    likedProvider.toggleLike(safari);
                  },
                );
              },
            ),
    );
  }
}
