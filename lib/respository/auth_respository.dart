

import 'package:mvvm/data/network/BaseApiService.dart';
import 'package:mvvm/data/network/NetworkApiService.dart';
import 'package:mvvm/res/app_url.dart';

class AuthRespository {
  BaseApiservices _apiservices = NetworkApiservices();

  Future<dynamic> loginApi(dynamic data)async{
    try{
      dynamic response = await _apiservices.getpostApiResponse(AppUrl.loginEndpoint, data);
      return response;

    }catch(e){
      throw e;

    }
  }

   Future<dynamic> signupApi(dynamic data)async{
    try{
      dynamic response = await _apiservices.getpostApiResponse(AppUrl.registerapiEndpoint, data);
      return response;

    }catch(e){
      throw e;

    }
  }
}