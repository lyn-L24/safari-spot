import 'package:flutter/material.dart';
import 'package:safarispot/models/safari_items.dart';
import 'package:safarispot/models/safaries.dart';
import 'package:safarispot/utility/constants/constant.dart' as constants;

class AppListView extends StatelessWidget {
  const AppListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      itemCount: constants.safariItems.length,
      itemBuilder: (context, index) {
        SafariItem currentSafari = constants.safariItems[index];
        return Container(
          alignment: Alignment.bottomLeft,
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            image: DecorationImage(
              image: AssetImage(currentSafari.image), // ✅ fixed
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                currentSafari.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Text(
                currentSafari.coords.toString(),
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        );
      },
    );
  }
}
