import 'package:flutter/material.dart';
class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 30, top: 30, right: 30),
      child: const Text(
        "Safari Spot",
        style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
} 

  // @override
  // Widget build(BuildContext context) {
  //   return Container(padding: EdgeInsets.only(left: 30, top: 30, right: 30),
  //    child: Row(
  //   children: [
  //     ClipOval(
  //       child: Image.network('https://unsplash.com/photos/a-giraffe-sitting-in-a-tree-in-a-field-Xq-cbpigm6I',
  //   width:50,
  //   height:50,
  //   fit: BoxFit.cover,
  //       )
  //     )
  //   ]
  //    )
    
  // );
  // }


