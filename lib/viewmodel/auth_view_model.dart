

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mvvm/respository/auth_respository.dart';
import 'package:mvvm/utility/utils.dart';

class AuthViewModel with ChangeNotifier{

  final _myRepo = AuthRespository();
  bool _loading = false;
  bool get loading => _loading;

  bool _signuploading = false;
  bool get signuploading => _signuploading;



  setLoading(bool value){
    _loading = value;
    notifyListeners();
  }

  
  setsignupLoading(bool value){
    _signuploading = value;
    notifyListeners();
  }


  Future<void> loginApi(dynamic data , BuildContext context) async {
    setLoading(true);
    _myRepo.loginApi(data).then((value){
      setLoading(false);
      Utils.flushbarerrormessage('Login Succesfully',context);
      if(kDebugMode){
        
      print(value.toString());
      }


    }).onError((error, stackTrace){
      setLoading(false);
      if(kDebugMode){
        Utils.flushbarerrormessage(error.toString(), context);
      print(error.toString());
      }

    });

  }


Future<void> signupApi(dynamic data , BuildContext context) async {
    setsignupLoading(true);
    _myRepo.signupApi(data).then((value){
      setsignupLoading(false);
      Utils.flushbarerrormessage('signup Succesfully',context);
      if(kDebugMode){
        
      print(value.toString());
      }


    }).onError((error, stackTrace){
      setsignupLoading(false);
      if(kDebugMode){
        Utils.flushbarerrormessage(error.toString(), context);
      print(error.toString());
      }

    });

}

}