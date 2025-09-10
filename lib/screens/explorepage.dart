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
      appBar: AppBar(
        title: Text('Explore Safaris'),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () => Navigator.pushNamed(context, '/liked'),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: safariLocations.length,
        itemBuilder: (context, index) {
          var safari = safariLocations[index];
    
          return MapCard(
            location: safari['location'],
            isFavorite: safari['isFavorite'], // use users favorite safaris
            onFavoriteTap: () {
              setState(() {
                safari['isFavorite'] = ! safari['isFavorite'];
              });
            },
          );
        },
      ),
    );
  }
}
