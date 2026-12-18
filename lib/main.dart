import 'package:bean_store/controllers/auth_controller.dart';
import 'package:bean_store/controllers/password_controller.dart';
import 'package:bean_store/screens/auth/signup_screen.dart';
import 'package:bean_store/screens/auth/splash_screen.dart';
import 'package:bean_store/utils/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

void main() async{
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=>PasswordController()),
        ChangeNotifierProvider(create: (_)=>AuthController()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Bean Store Official',
        theme: AppTheme.lightTheme,
        home: SplashScreen(),
      ),
    );
  }
}
