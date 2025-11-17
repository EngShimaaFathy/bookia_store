

import 'package:bookia_store/feature/auth/presentation/page/login.dart';
import 'package:flutter/material.dart';

class PasswordChanged extends StatelessWidget {
  const PasswordChanged({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Image(image: NetworkImage('file:///C:/Users/ALTAWKEEL/Downloads/Successmark.svg'),width: 100,height: 100,),
          SizedBox(height: 20,),
          Text('Password changed',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
          Text('your Password has been changed successfully ',style: TextStyle(fontSize: 30),),
          SizedBox(height: 30,),
          Container(
            width: 300,
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFBFA054),),
                onPressed: (){
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) =>LoginScreen()),
                  );
                },
                child: Text('Back To Login',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),)
            ),
          ),


        ],
      ),

    );
  }
}
