import 'package:flutter/material.dart';

class CustomBootomNavigationBar extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(icon: Icon(Icons.home_outlined)),
              BottomNavigationBarItem(icon: Icon(Icons.maps_ugc_outlined)),
              BottomNavigationBarItem(icon: Icon(Icons.heart_broken)),
              BottomNavigationBarItem(icon: Icon(Icons.perm_identity_outlined)),
        ]
    );
  }
}