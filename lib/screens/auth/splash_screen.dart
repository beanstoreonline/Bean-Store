import 'dart:async';

import 'package:bean_store/admin/admin_dashboard.dart';
import 'package:bean_store/screens/auth/login_screen.dart';
import 'package:bean_store/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../utils/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void goToNextScreen() async{
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    String? uid= _prefs.getString("uid");
    String? role= _prefs.getString("role");
    Timer(
      Duration(seconds: 3),
          () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return LoginScreen();
          },
        ),
      ),
    );
    if(uid != null){
      if(role == "admin"){
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context){
          return AdminDashboard();
        }), (route) => false,);
      }else{
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context){
          return HomeScreen();
        }), (route) => false,);
      }
    }else{
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
        return LoginScreen();
      }));
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    goToNextScreen();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          spacing: 20,
          mainAxisAlignment: .center,
          children: [
            Image.asset("assets/logos/bean_logo.png")
                .animate()
                .fade(duration: 500.ms)
                .scale(delay: 500.ms),
            SpinKitThreeInOut(color: AppColors.lightGreen),
          ],
        ),
      ),
      // .move(delay: 300.ms, duration: 600.ms),
    );
  }
}
