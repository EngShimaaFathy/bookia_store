
import 'package:bookia_store/feature/auth/presentation/page/login.dart';
import 'package:bookia_store/screens/registerScreen.dart';
import 'package:flutter/material.dart';
import 'package:bookia_store/core/utils/appColor.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/constant/appImages.dart' show AppImages;

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        children: [
          Image.asset(
            AppImages.cover,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,),
          Spacer(flex: 2,),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
                SvgPicture.asset(AppImages.logo,),

                Text('Order Your Book Now !',style: TextStyle(fontSize: 30),),
                Spacer(flex: 5,),
                SizedBox(height: 150,),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor:AppColor.primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          )
                      ),
                      onPressed: (){
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) =>LoginScreen()),
                        );
                      },
                      child: Text('Login',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),)
                  ),
                ),

                SizedBox(height: 20,),
                Container(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor:Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          )
                      ),
                      onPressed: (){
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) =>RegisterScreen()),
                        );
                      },
                      child: Text('Register',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.black),)
                  ),
                ),
                Spacer(flex: 2,)
              ],
            ),
          ),
        ],
      ),

    );
  }
}
