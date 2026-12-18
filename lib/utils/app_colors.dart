


import 'package:flutter/material.dart';





class AppColors {
 static const Color  bgColor = Color(0xFFfefefe) ;
 static const Color  txtColor = Color(0xFF010101) ;
 static const Color  lightGreen = Color(0xFF23e358) ;
 static const Color  darkGreen = Color(0xFF01b14b) ;

 static const LinearGradient myGradient= LinearGradient(
     begin: Alignment.topLeft,
     end: Alignment.bottomRight,
     colors: [
  lightGreen,
  darkGreen,
  lightGreen
 ]);
}