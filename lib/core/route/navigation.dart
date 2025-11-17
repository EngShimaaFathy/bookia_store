import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

pushTo(buildContext,context,Widget newScreen)
{
Navigator.push(context,
    MaterialPageRoute(builder: (context)=>newScreen),
  );
}
pushReplacementTo(buildContext,context,Widget newScreen)
{
  Navigator.pushReplacement(context,
      MaterialPageRoute(builder: (context)=>newScreen)
  );
}

pop(BuildContext context)
{
Navigator.pop(context);
}