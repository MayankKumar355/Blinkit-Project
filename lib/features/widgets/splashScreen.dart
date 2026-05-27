import 'dart:async';
import 'package:dowld/helper/authWrapper.dart';
import 'package:dowld/main.dart'; // jahan main.dart hai uska path
import 'package:flutter/material.dart';

import '../blinkitLoginScreen.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => AuthWrapper()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0XFFF7CB45),
      body: Center(
        child: Image.asset(
          'assets/images/blinkit-app.png',
          width: 375,
          height: 164,
        ),
      ),
    );
  }
}