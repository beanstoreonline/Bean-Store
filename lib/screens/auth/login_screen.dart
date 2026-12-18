





import 'package:bean_store/controllers/auth_controller.dart';
import 'package:bean_store/controllers/password_controller.dart';
import 'package:bean_store/screens/auth/signup_screen.dart';
import 'package:bean_store/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    AuthController authController = Provider.of<AuthController>(context);
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
            gradient: AppColors.myGradient
        ),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: .center,
            children: [
              SizedBox(height: 20,),
              Text("Login Screen",style: Theme.of(context).textTheme.headlineLarge,),
              SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: emailController,
                  validator: (value){
                    if(value!.isEmpty){
                      return "Email is Empty";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    hintText: "Email",
                  ),
                ),
              ),Padding(
                padding: const EdgeInsets.all(8.0),
                child: Consumer<PasswordController>(builder: (_,provider,_){
                  return TextFormField(
                    obscureText: provider.isVisible,
                    controller: passController,
                    validator: (value){
                      if(value!.isEmpty){
                        return "Password is Empty";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.password),
                      suffixIcon:IconButton(onPressed: (){
                        provider.changeVisibility();
                      }, icon: provider.isVisible?Icon(Icons.visibility):Icon(Icons.visibility_off)),
                      hintText: "Password",
                    ),
                  );
                })
              ),
              SizedBox(height: 20,),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      elevation:10,
                      shadowColor: Colors.grey,

                      minimumSize: Size(200,50)
                  ),
                  onPressed: ()async{
                    if(formKey.currentState!.validate()){
                    String result=  await authController.loginUser(emailController.text, passController.text, context);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result)));
                    }
                  }, child: Text("Login")),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: .center,
                children: [
                  Text("Don't Have An Account? "),
                  TextButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context){
                      return SignupScreen();
                    }));
                  }, child: Text("Signup Here..!"),)
                ],
              )

            ],
          ),
        ),
      ),
    );
  }
}
