



import 'package:bean_store/controllers/auth_controller.dart';
import 'package:bean_store/screens/auth/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    AuthController authController = Provider.of<AuthController>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Admin Dashboard"),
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
