
import 'package:flutter/material.dart';
import 'package:mvvm/utility/routes/routes_name.dart';
import 'package:mvvm/view/screen/home_page.dart';
import 'package:mvvm/view/screen/login_screen.dart';
import 'package:mvvm/view/screen/signup_view.dart';

class Routes {

  static MaterialPageRoute<dynamic> generateRoute(RouteSettings settings){

    switch(settings.name){
      case RoutesName.home:
         return MaterialPageRoute(builder: (BuildContext context) => const HomePage());

      case RoutesName.login:
         return MaterialPageRoute(builder: (BuildContext context) => const LoginScreen());

      case RoutesName.signup:
         return MaterialPageRoute(builder: (BuildContext context) => const signUpview());   

      default:
      return MaterialPageRoute(builder: (BuildContext context) => Scaffold(
        body: Center(
          child: Text('No Route defined for ${settings.name}'),
        ),

      ));
    }
  }
}