import 'dart:async';

import 'package:evently_final/ui/core/assets/images.dart';
import 'package:evently_final/ui/screens/onboarding.dart';
import 'package:flutter/material.dart';


class Splash extends StatefulWidget{
  static const String routeName = 'Splash';
  const Splash({super.key});
  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Timer(
        Duration(seconds: 2),
            () => Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (BuildContext context) => OnBoarding())));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
    child: Scaffold(
      body: Center(
        child: Image.asset(
          AppImages.appLogo,
          color: Theme.of(context).primaryColor,
        ),
      ),
    ),
    );
  }
}