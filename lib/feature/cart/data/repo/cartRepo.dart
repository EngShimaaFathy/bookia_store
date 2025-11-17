

import 'dart:math';
import 'dart:ui';

import 'package:bookia_store/core/services/api_endPoints.dart';
import 'package:bookia_store/core/services/dio_provider.dart';

class CartRepo
{
  static Future<CartReponse?> checkout() async
  {
    try{

      var res=await DioProvider.get(
          endPoint: ApiEndPoint.cart,
          headers: {"Authorization":"Bearer${SharedPref.getToken()}"},

      );
      if(res.statusCode==200)
        {
          return CartResponse.fromJson(res.data);
        }else
          {
            return null;
          }
    }on Exception catch(e)
    {
      log(e.toString());
      return null;
    }
  }
}