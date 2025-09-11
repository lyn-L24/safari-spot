import 'package:flutter/material.dart';
import 'package:safarispot/data/models/safarimodel.dart';
import 'package:safarispot/utility/constants/constant.dart';
import 'package:safarispot/widgets/mapcard.dart';

class ExploreScreen extends StatefulWidget {
  @override
  _ExploreScreenState createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // ✅ white background
      appBar: AppBar(
        title: Text('Explore Safaris'),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () => Navigator.pushNamed(context, '/liked'),
          ),
        ],
      ),
      body: Column(
        children: [
          // ✅ show downloaded image (place your image in assets/images/...)
          Image.asset("assets/images/buffalo.jpg", // change to your image file name
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          // ✅ safari list
          Expanded(
            child: ListView.builder(
              itemCount: safariLocations.length,
              itemBuilder: (context, index) {
                var safari = safariLocations[index];

                return MapCard(
                  location: safari['location'],
                  isFavorite: safari['isFavorite'], 
                  onFavoriteTap: () {
                    setState(() {
                      safari['isFavorite'] = !safari['isFavorite'];
                    });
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
