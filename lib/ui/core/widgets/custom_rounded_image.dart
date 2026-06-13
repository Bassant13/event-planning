import 'package:flutter/material.dart';

import '../mobile_size.dart';


class CustomRoundedImage extends StatelessWidget{
  String imageName ;
  CustomRoundedImage({
    required this.imageName
});
  @override
  Widget build(BuildContext context) {
    return  ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.asset(
        imageName,
        height: getMobileScreenHeight(context) * .28,
        width: getMobileScreenWidth(context) ,
        fit: BoxFit.fill,
      ),
    );
  }
}