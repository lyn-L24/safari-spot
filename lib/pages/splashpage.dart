import 'package:flutter/material.dart';
import 'package:safarispot/pages/loginpage.dart';
import 'package:safarispot/utility/constants/constant.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mainColor,
      body: const Center(
        child: Icon(Icons.pets, color: Colors.white, size: 100),
      ),
    );
  }
}
//import 'package:flutter/material.dart';
//import 'package:safarispot/pages/homepage.dart';


//-----GLOBAL VARIABLES-----
//final Color mainColor = Color.fromRGBO(49, 114, 82, 1);


//class SplashPage extends StatelessWidget {
//  const SplashPage({super.key});

//  @override
//  Widget build(BuildContext context) {

   // Future.delayed(const Duration(seconds: 2), () {
      //Navigator.of(context)
       //   .push(MaterialPageRoute(builder: (context) => Safarispot()));
    //});

   // return Container(
    //  color: mainColor,
    //  child: Stack(
   //     children: [
        //  Align(
        //    alignment: Alignment.center,
            //child: Icon(Icons.pets, color: Colors.white, size: 90),
          //),
         // Align(
          //  alignment: Alignment.bottomCenter,
            //child: Container(
              //margin: EdgeInsets.only(bottom: 80),
              //child: CircularProgressIndicator(
                //valueColor: AlwaysStoppedAnimation<Color>(Colors.white)
            //  )
         //   )
        //  )
   //     ],
 //     )
//    );
 // }
//}

