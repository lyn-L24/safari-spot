// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:safarispot/pages/explorepage.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter/foundation.dart';
// import '../data/services/auth_services.dart';
// import 'dart:html' as html;

// class WelcomePage extends StatefulWidget {
//   @override
//   _WelcomePageState createState() => _WelcomePageState();
// }

// class _WelcomePageState extends State<WelcomePage> {
//   Future<void> _handleLogout() async {
//     bool confirmLogout = await showDialog(
//           context: context,
//           builder: (BuildContext context) {
//             return AlertDialog(
//               title: Text('Confirm Logout'),
//               content: Text('Are you sure you want to log out?'),
//               actions: [
//                 TextButton(
//                   onPressed: () => Navigator.of(context).pop(false),
//                   child: Text('Cancel'),
//                 ),
//                 TextButton(
//                   onPressed: () => Navigator.of(context).pop(true),
//                   child: Text('Logout', style: TextStyle(color: Colors.red)),
//                 ),
//               ],
//             );
//           },
//         ) ?? false;

//     if (confirmLogout) {
//       if (kIsWeb) {
//         html.window.localStorage.remove('user');
//         html.window.localStorage.remove('token');
//       } else {
//         final prefs = await SharedPreferences.getInstance();
//         await prefs.remove('user');
//         await prefs.remove('token');
//       }

//       Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<Map<String, dynamic>?>(
//       future: AuthService.getCurrentUser(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Scaffold(
//             body: Center(child: CircularProgressIndicator()),
//           );
//         }

//         if (!snapshot.hasData || snapshot.data == null) {
//           return Scaffold(
//             body: Center(child: Text('Unable to load user data')),
//           );
//         }

//         final userData = snapshot.data!;
//         final String name = userData['name'] ?? 'User';
//         final String role = userData['role'] ?? 'Unknown';

//         return Scaffold(
//           body: Stack(
//             children: [
//               Container(
//                 decoration: BoxDecoration(
//                   image: DecorationImage(
//                     image: AssetImage('buffalo.jpg'),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 height: MediaQuery.of(context).size.height,
//                 width: MediaQuery.of(context).size.width,
//               ),
//               Container(
//                 color: Colors.black.withOpacity(0.5),
//               ),
//               Center(
//                 child: Padding(
//                   padding: EdgeInsets.only(top: 40.0),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       CircleAvatar(
//                         radius: 80,
//                         backgroundColor: Colors.white,
//                         child: userData['photoUrl'] != null
//                             ? ClipOval(
//                                 child: Image.network(
//                                   userData['photoUrl'],
//                                   fit: BoxFit.cover,
//                                   width: 160,
//                                   height: 160,
//                                   errorBuilder: (context, error, stackTrace) {
//                                     return Icon(
//                                       Icons.person,
//                                       size: 100,
//                                       color: Colors.green[700],
//                                     );
//                                   },
//                                 ),
//                               )
//                             : Icon(
//                                 Icons.person,
//                                 size: 100,
//                                 color: Colors.green[700],
//                               ),
//                       ),
//                       SizedBox(height: 20),
//                       Text(
//                         'Welcome!',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 25,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       Text(
//                         name,
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 36,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text(
//                         'Role: $role',
//                         style: TextStyle(
//                           color: Colors.white70,
//                           fontSize: 18,
//                         ),
//                       ),
//                       SizedBox(height: 8),
//                       Text(
//                         'We are glad to have you back!',
//                         style: TextStyle(
//                           color: Colors.white70,
//                           fontSize: 18,
//                           fontStyle: FontStyle.italic,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                       SizedBox(height: 30),
//                       OutlinedButton(
//                         style: OutlinedButton.styleFrom(
//                           side: BorderSide(color: Colors.white),
//                           padding:
//                               EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//                         ),
//                         onPressed: () {
//                         Navigator.pushReplacementNamed(context, '/explore');
//                         },
//                         child: Text(
//                           "Explore Now",
//                           style: TextStyle(color: Colors.white, fontSize: 18),

//                         ),
//                       ),
//                       SizedBox(height: 30),
//                       OutlinedButton(
//                         style: OutlinedButton.styleFrom(
//                           side: BorderSide(color: Colors.red),
//                           padding:
//                               EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//                         ),
//                         onPressed: _handleLogout,
//                         child: Text(
//                           "Log Out",
//                           style: TextStyle(
//                               color: Colors.red,
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
