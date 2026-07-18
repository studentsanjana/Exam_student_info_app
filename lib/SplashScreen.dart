import 'dart:async';

import 'package:flutter/material.dart';

 class SplashScreen extends StatefulWidget {
   const SplashScreen({super.key});

   @override
   State<SplashScreen> createState() => _SplashScreenState();
 }

 class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushNamed(context, '/register');
    },);
  }
   @override
   Widget build(BuildContext context) {
     return Scaffold(
       backgroundColor: Colors.indigo,
       body:Center(
         child: Column(
           mainAxisAlignment: MainAxisAlignment.center,
           children: [
             Icon(Icons.school, size: 100, color: Colors.white,),
             Text("Student Infromation App", style: TextStyle(
               fontSize: 20, fontWeight: FontWeight.bold,
               color: Colors.white,
             ),),
             SizedBox(height: 10,),
             CircularProgressIndicator(
               color: Colors.white,
             ),
             SizedBox(height: 10,),
             Text("Loading...", style: TextStyle(color: Colors.white),),
           ],
         ),
       ),
     );
   }
 }


