import 'package:another_flushbar/flushbar.dart';
import 'package:another_flushbar/flushbar_route.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Utils {
 static void feildfocusnode(BuildContext context, FocusNode current, FocusNode nextFocus){
  current.unfocus();
  FocusScope.of(context).requestFocus(nextFocus);
}
  static toastMessage(String message){
    Fluttertoast.showToast(msg: message,
    backgroundColor: Colors.white,
    textColor: Colors.black,
    // fontSize: 16,
    
    );
    
  }

  static void flushbarerrormessage(String message, BuildContext context){
    showFlushbar(context: context, flushbar: Flushbar(
      message: message,
      backgroundColor: Colors.red,
    // titleColor: Colors.white,
    // titleText: Text('Error'),
    messageColor: Colors.white,
    duration: Duration(seconds: 3),
    margin: EdgeInsets.only(left:15, right: 15),
    borderRadius: BorderRadius.circular(3),
   icon: Icon(Icons.error, color: Colors.white,),
   flushbarPosition: FlushbarPosition.TOP,
      
    )..show(context),
    );
  }

  static snackBar (String message, BuildContext context){
  return ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        children: [
          Icon(Icons.error, color: Colors.white,),
          SizedBox(width: 10,),
          Text(message,),
           
        ],
      ),
      backgroundColor: Colors.red,
      duration: Duration(seconds: 3),
      //   shape: RoundedRectangleBorder(
      // borderRadius: BorderRadius.circular(15),
      
    //),
      
    ),
  );
  }
}