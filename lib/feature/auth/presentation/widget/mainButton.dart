
import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/appColor.dart';

class Mainbutton extends StatelessWidget {
  const Mainbutton({super.key, required this.onPressed, required this.width, required this.height, required this.bgColor, required this.textColor, this.borderColor});

  final Function()onPressed;
  final double width;
  final double height;
  final Color bgColor;
  final Color textColor;
  final Color? borderColor;


  @override
  Widget build(BuildContext context) {
    return SizedBox(

      width: width,
      height: height,
      child: ElevatedButton(

        style:ElevatedButton.styleFrom(
          side:BorderSide(
          color:borderColor!=null
          ?AppColor.darkColor:Colors.transparent
      ),
          backgroundColor:bgColor,
          shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(8),
      ),
        ), onPressed: () {  },
        child: null,

    ));
  }
}
