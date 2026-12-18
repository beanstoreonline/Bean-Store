



import 'package:flutter/material.dart';

class PasswordController extends ChangeNotifier{
  bool isVisible= true;
  void changeVisibility(){
    isVisible = !isVisible;
    notifyListeners();
  }
}
//
// if(isVisible == true){
// isVisible = false;
// }else{
// isVisible= true;
// }
//
// isVisible = isVisible?false:true;