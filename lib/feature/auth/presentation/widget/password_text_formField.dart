

import 'package:bookia_store/core/constant/appImages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_svg/svg.dart' as filled;

class PasswordTextFormfield extends StatefulWidget {
  const PasswordTextFormfield({super.key, required this.controller, this.validator, this.hintText});
  
  
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String? hintText;

  @override
  State<PasswordTextFormfield> createState() => _PasswordTextFormfieldState();
}

class _PasswordTextFormfieldState extends State<PasswordTextFormfield> {
  
  bool isObscure=true;
  
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      
      obscureText: isObscure,
      controller: widget.controller,
      decoration: InputDecoration(
        
        hintText: widget.hintText,
        suffixIcon: GestureDetector(
          onTap: (){
            setState(() {
              isObscure= !isObscure;
            });
          },child: Row(
          
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppImages.eye)
          ],
          
        ),
        )
        
      ),
      validator: widget.validator,
      
    );
  }
}
