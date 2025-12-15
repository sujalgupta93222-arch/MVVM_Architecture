import 'package:flutter/material.dart';


class PasswordViewProvider extends ChangeNotifier{
  bool hidden = true;

  void passwordview(){
    hidden = !hidden;
    debugPrint('password click');
    notifyListeners();
  }
}