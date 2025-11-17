

import 'package:bookia_store/core/constant/appImages.dart';
import 'package:bookia_store/screens/forgetPassword.dart';
import 'package:bookia_store/screens/registerScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {

    bool isObsecure=true;

    return Scaffold(
      appBar: AppBar(
      title: Row(
        children: [
          GestureDetector(
              onTap:() {
                Navigator.pop(context);
              },
              child: SvgPicture.asset(AppImages.back))
        ],
      ),
    ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text('Welcome back! Glad to see you Again ',style: TextStyle(fontSize: 30),),
            SizedBox(height: 20,),
            TextFormField(
              decoration: InputDecoration(
                  hintText: 'Enter your E-mail',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  )
              ),
            ),
            SizedBox(height: 20,),
            TextFormField(
              decoration: InputDecoration(
                  hintText: 'Enter your password',
                  suffixIcon: GestureDetector(
                      onTap: (){
                        setState(() {
                          isObsecure= ! isObsecure;


                        });


                      },
                      child: Icon(Icons.remove_red_eye)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  )
              ),
            ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [TextButton(onPressed: (){

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) =>ForgetPassword()),
                );
              }, child: Text('forget password'))],),
            SizedBox(height: 20,),
            Container(
              width: 400,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFBFA054)),
                  onPressed: (){},
                  child: Text('Login',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),)
              ),
            ),
            Row(
              children: [
                Expanded(child: Divider()),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text('OR'),
                ),
                Expanded(child: Divider())
              ],
            ),
            SizedBox(height: 20,),
            Container(
              width: 300,
              child: Row(
                children: [

                  ElevatedButton(
                      onPressed: (){},
                      child: Text('Sign in with Google',style: TextStyle(fontSize: 20,color: Colors.black),)
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Container(
              width: 300,
              child: ElevatedButton(
                  onPressed: (){},
                  child: Text('Sign in with Apple',style: TextStyle(fontSize: 20,color: Colors.black),)
              ),
            ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Don\'t have an Account ? '),
                TextButton(onPressed: (){

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) =>RegisterScreen()),
                  );
                },
                    child:Text('Register Now '))
              ],
            )


          ],
        ),
      ),
    );
  }
}
