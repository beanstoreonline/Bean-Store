



import 'package:bean_store/admin/admin_dashboard.dart';
import 'package:bean_store/screens/home_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController  extends ChangeNotifier{
 bool isLoading = false;
 final FirebaseAuth _auth= FirebaseAuth.instance;
 final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  //Signup
 Future<String> signupUser(String name,String email,String password)async{
  try{
   isLoading = true;
   notifyListeners();
   UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
   await _firestore.collection("users").doc(userCredential.user!.uid).set({
    "uid":userCredential.user!.uid,
    "name":name,
    "email":email.toLowerCase().trim(),
    "wishlist":[],
    "role":"user",
    "address":"",
    "contact":""
   });
   isLoading = false;
   notifyListeners();
   return "User Created Successfully";
  }catch(e){
   isLoading = false;
   notifyListeners();
   return e.toString();
  }
 }



  //Login
  Future<String> loginUser(String email,String password,BuildContext context)async{
  try{
   isLoading = true;
   notifyListeners();

  UserCredential userCredential =  await _auth.signInWithEmailAndPassword(email: email, password: password);
  DocumentSnapshot doc= await _firestore.collection("users").doc(userCredential.user!.uid).get();
  SharedPreferences _prefs =await SharedPreferences.getInstance();
  _prefs.setString("uid", userCredential.user!.uid);
  _prefs.setString("role", doc["role"]);
  if(doc["role"] == "admin"){
   Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context){
    return AdminDashboard();
   }), (route) => false);
  }else{
   Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context){
    return HomeScreen();
   }), (route) => false);
  }



   isLoading = false;
   notifyListeners();
   return "User Logged In Successfully";
  }catch(e){
   isLoading = false;
   notifyListeners();
   return e.toString();
  }
  }

  //Logout
 Future<void> logoutUser()async{
  try{
   _auth.signOut();
   SharedPreferences _prefs=await SharedPreferences.getInstance();
   _prefs.clear();
  }catch(e){}
 }

  //forget Password




}