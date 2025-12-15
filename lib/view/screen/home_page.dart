import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:matcher/matcher.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.amber,

      appBar: AppBar(
         title: Text(
    "Homepage",
    style: TextStyle(color: Colors.white),
  ),
        actions: [
          TextButton(onPressed: (){

          }, child: Text('Logout',style: TextStyle(color: Colors.white,),),
          ),
        ],
        backgroundColor: Colors.red,
       
      ),
      body: SafeArea(
        child: Center(
          
          child: Column(
            
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
          children: [
          
           Container(
            decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(15),
    boxShadow: [
      BoxShadow(
        color: Colors.black26,   // shadow color
        spreadRadius: 5,         // shadow ka phailav
        blurRadius: 10,          // softness
        offset: Offset(0, 9),
      ),  
      ]  // x, y direction of shadow
      ),
             child: Card(
               elevation: 10,
               shadowColor: Colors.black54,
               shape: RoundedRectangleBorder(
                 borderRadius: BorderRadius.circular(15),
                 
               ),
               child: ClipRRect(
                 borderRadius: BorderRadius.circular(15),
                 child: Image.network(
                   'https://picsum.photos/600?random=101',
                   height: 250,
                   width: 350,
                   fit: BoxFit.cover,
                 ),
               ),
             ),
           ),

           SizedBox(height: 20,),
           ElevatedButton(onPressed: (){}, child: Text('Button')),
          ],
                ),
        )),



    );
  }
}