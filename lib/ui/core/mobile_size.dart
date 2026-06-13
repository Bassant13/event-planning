
import 'package:flutter/cupertino.dart';

double getMobileScreenHeight(BuildContext context){
  double screenHeight = MediaQuery.of(context).size.height;
  return screenHeight;
}
double getMobileScreenWidth(BuildContext context){
  double screenWidth = MediaQuery.of(context).size.width;
  return screenWidth;
}