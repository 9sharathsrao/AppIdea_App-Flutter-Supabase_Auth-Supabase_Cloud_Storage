import 'package:appidea/view/homeScreen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool isLogin = true;

  _handleAuth() async {   

    try{

      final supbase = Supabase.instance.client;

      final authResponse = isLogin ? await supbase.auth.signInWithPassword(password: _passwordController.text, email: _emailController.text.trim()) : await supbase.auth.signUp(password: _passwordController.text ,email: _emailController.text.trim());

      print("Auth Response.user");
      print(authResponse.user);

      if(authResponse.user != null){
        if(isLogin){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Homescreen()));
        }
        //If it is sign up mode
        else{
          showMessage("Verify your email! Check inbox");
          setState(() {
              isLogin = true;
            });
        }
      }
      else{
        showMessage("Verify your email! Check inbox");
      }
    }
    on AuthException catch(ae){
      showMessage(ae.message);
      print("Error in Auth ${ae.message}");
    }
    catch(e){
      showMessage("Error Occurred ${e.toString()}");
      print("Error Occurred ${e.toString()}");
    }
  }

  showMessage(String message){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome to AppIdea", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
            Text(isLogin ? "Login back to your AppIdea account" : "Register your new account on AppIdea"),

            SizedBox(height: 30,),
            TextField(controller: _emailController, decoration: InputDecoration(labelText: "Email", border: OutlineInputBorder(borderSide: BorderSide(color: Colors.purple, width: 0.6))), autofocus: true,),

            SizedBox(height: 10,),
            TextField(controller: _passwordController, decoration: InputDecoration(labelText: "Password", border: OutlineInputBorder(borderSide: BorderSide(color: Colors.purple, width: 0.6))), obscureText: true, ),

            SizedBox(height: 20,),
            OutlinedButton(onPressed: _handleAuth, child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(isLogin ? "Login" : "Register"),
            )),
            SizedBox(height: 10,),
            TextButton(onPressed: (){
              setState(() {
                isLogin = !isLogin;
              });
            }, child: Text(isLogin ? "Create new account" : "Login to your exisiting account!"))
          ],
        ),
      ),
    );
  }
}