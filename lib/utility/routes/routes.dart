
import 'package:flutter/material.dart';
import 'package:mvvm/utility/routes/routes_name.dart';
import 'package:mvvm/view/screen/home_page.dart';
import 'package:mvvm/view/screen/login_screen.dart';

class Routes {

  static MaterialPageRoute<dynamic> generateRoute(RouteSettings settings){

    switch(settings.name){
      case RoutesName.home:
         return MaterialPageRoute(builder: (BuildContext context) => const Homepage());

      case RoutesName.login:
         return MaterialPageRoute(builder: (BuildContext context) => const LoginScreen());   

      default:
      return MaterialPageRoute(builder: (BuildContext context) => Scaffold(
        body: Center(
          child: Text('No Route defined for ${settings.name}'),
        ),

      ));
    }
  }
}