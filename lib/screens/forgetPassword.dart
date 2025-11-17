
import 'package:bookia_store/screens/otpVerfication.dart';
import 'package:flutter/material.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        leading: Icon(Icons.arrow_back),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text('Forget Password',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
            SizedBox(height: 10,),
            Text('Don\'t worry ! It occurs ,please Enter email address linked with your account ',style: TextStyle(fontSize: 20,color: Colors.grey),),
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
            Container(
              width: 400,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFBFA054)),
                  onPressed: (){
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) =>OtpScreen()),
                    );
                  },
                  child: Text('Send code',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),)
              ),
            ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Remember password'),
                TextButton(onPressed: (){},
                    child:Text('Login '))
              ],
            )


          ],
        ),
      ),

    );
  }
}
