import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:safarispot/providers/liked_provider.dart';
import 'package:safarispot/utility/constants/constant.dart';
// import 'package:safarispot/widgets/map_card.dart';
import 'package:safarispot/widgets/mapcard.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  String query = "";

  @override
  Widget build(BuildContext context) {
    final likedProvider = Provider.of<LikedProvider>(context);

    // Filter safari list by search query
    final filteredSafaris = safariLocations
        .where((safari) =>
            safari['title'].toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Discover'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.pushNamed(context, '/liked');
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.pushNamed(context, '/profile');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // 🔍 Search bar
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search safaris...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
            ),
          ),
          // Safari list
          Expanded(
            child: filteredSafaris.isEmpty
                ? const Center(child: Text("No safaris found"))
                : ListView.builder(
                    itemCount: filteredSafaris.length,
                    scrollDirection: Axis.vertical,
                    itemBuilder: (context, index) {
                      final safari = filteredSafaris[index];
                      final isLiked = likedProvider.isLiked(safari);

                      return MapCard(
                        location: safari['coords'],
                        title: safari['title'],
                        isFavorite: isLiked,
                        onFavoriteTap: () {
                          likedProvider.toggleLike(safari);
                        },
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  'You tapped on ${safari['title']} safari!'),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
