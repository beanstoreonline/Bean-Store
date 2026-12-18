



import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/auth_controller.dart';
import 'auth/splash_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AuthController authController = Provider.of<AuthController>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("User Home Screen"),
      ),
      body: Center(child: ElevatedButton(onPressed: ()async{
        await authController.logoutUser();
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context){
          return SplashScreen();
        }), (route) => false);
      }, child: Text("Logout")),),
    );
  }
}
