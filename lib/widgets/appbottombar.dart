import 'package:flutter/material.dart';
import 'package:safarispot/pages/explorepage.dart';
import 'package:safarispot/pages/landingPage.dart';
import 'package:safarispot/screens/explorescreen.dart';
import 'package:safarispot/pages/pinspage.dart';
import 'package:safarispot/pages/likedpage.dart';
import 'package:safarispot/pages/profilepage.dart';

class AppBottomBar extends StatelessWidget {
  final int selectedIndex;

  const AppBottomBar({super.key, required this.selectedIndex, required Null Function(int p1) onItemSelected});

  void _onItemTapped(BuildContext context, int index) {
    Widget nextPage;
    switch (index) {
      case 0:
        nextPage = const Safarispot();
        break;
      case 1:
        nextPage = const ExplorePage();
        break;
      case 2:
        nextPage = const PinsPage();
        break;
      case 3:
        nextPage = LikedPage();
        break;
      case 4:
        nextPage = const ProfilePage();
        break;
      default:
        nextPage = const Safarispot();
    }

    if (index != selectedIndex) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => nextPage),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      {'icon': Icons.home, 'label': 'Home'},
      {'icon': Icons.explore, 'label': 'Explore'},
      {'icon': Icons.pin_drop, 'label': 'Pins'},
      {'icon': Icons.favorite, 'label': 'Liked'},
      {'icon': Icons.person_outline, 'label': 'Profile'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final isSelected = index == selectedIndex;
          return GestureDetector(
            onTap: () => _onItemTapped(context, index),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: isSelected
                  ? BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: const Color.fromRGBO(49, 114, 82, 1),
                    )
                  : null,
              child: Row(
                children: [
                  Icon(
                    items[index]['icon'] as IconData,
                    color: isSelected ? Colors.white : Colors.grey,
                  ),
                  if (isSelected)
                    Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: Text(
                        items[index]['label'] as String,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
