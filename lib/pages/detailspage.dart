import 'package:flutter/material.dart';
import 'package:safarispot/utility/constants/constant.dart';


class DetailsPage extends StatelessWidget{
 @override
 Widget build(BuildContext context){
  var selecteditem = safariItems[0];

return Scaffold(
  backgroundColor: Colors.white,
  body: Column(
    children: [
      Expanded(
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(40),
            bottomRight: Radius.circular(40)
          ),
      child:Stack(
        children: [
          Container(
  padding: EdgeInsets.all(30),
  decoration: BoxDecoration(
    image: DecorationImage(
      image:NetworkImage(selecteditem.path),
      fit: BoxFit.cover
    )
  )
),
Positioned.fill(
  child: Container(
    padding: EdgeInsets.all(30),
  decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Colors.transparent,
        Colors.black.withOpacity(0.7)
      ],
      begin: Alignment.center, end: Alignment.bottomCenter
    )
  )
)
,
  ),

        ],
         ),
        ),
    ),
    Expanded(
      child: Text('Details Bottom'))
    ]
    ),
  );
 } 
}