import 'dart:developer';

import 'package:bookia_store/core/services/api_endPoints.dart';
import 'package:bookia_store/core/services/dio_provider.dart';
import 'package:bookia_store/feature/auth/data/models/request/auth_params.dart';
import 'package:bookia_store/feature/auth/data/models/response/authResponse.dart';
import 'package:dio/dio.dart';


class authRepo
{
  register()async
  {
     var res= await DioProvider.post(

         endPoint:ApiEndPoint.register,

         data: {

        "name" : "Ahmed",
        "email" : "sayed12301144@gmail.com",
        "password":"12345678",
        "password_confirmation" :"12345678"

      }, );
     if(res.statusCode==201)
        {
          var data=res.data;
        }else
          {}


  }


  Future<AuthResponse?>login(AuthParams params) async
  {
    try{
    var res = await DioProvider.post(endPoint: ApiEndPoint.login,
        data: { "email": "sayed332@gmail.com",
          "password": "12345678"}
    );
    if (res.statusCode == 200) {
      var data = res.data;
      return AuthResponse.fromJson(data);
    } else {
      return null;
    }
  } on Exception catch (e)
  {
    log(e.toString());
    return null;
  }
}
}