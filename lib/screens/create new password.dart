import 'package:bookia_store/screens/passwordChanged.dart';
import 'package:flutter/material.dart';

class CreateNewPassword extends StatelessWidget {
  const CreateNewPassword({super.key});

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
            Text('Create new password ',style: TextStyle(fontSize: 30),),
            SizedBox(height: 20,),
            Text('Your new password must be unique from those previously used. '),
            SizedBox(height: 10,),
            TextFormField(
              decoration: InputDecoration(
                  hintText: 'New password',
                  suffixIcon: Icon(Icons.remove_red_eye),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  )
              ),
            ),
            SizedBox(height: 20,),
            TextFormField(
              decoration: InputDecoration(
                  hintText: 'Confirm password',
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
                      MaterialPageRoute(builder: (context) =>PasswordChanged()),
                    );
                  },
                  child: Text('Reset Password ',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),)
              ),
            ),



          ],
        ),
      ),

    );
  }
}
