import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rs/IntroPage.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5), (){
      Navigator.pushReplacement(context,
      MaterialPageRoute(
          builder: (context) => IntroPage(),
      ));

    } );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Container(
        color: Colors.redAccent,
        child: Center(
          child: Text('Rupesh',
            style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.w900,
                color: Colors.amberAccent
            ),),
        ),
      ),
    );

  }
}