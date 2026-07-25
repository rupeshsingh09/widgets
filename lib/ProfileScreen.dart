import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget{
  final String? name;

  ProfileScreen([this.name]);
  @override
  Widget build(BuildContext context) {
       return Scaffold(
         appBar: AppBar(
           title: Text('My Profile')),
         body: Center(
           child: Column(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               Text(" $name ",

             style: TextStyle(fontSize: 21,
                     fontWeight: FontWeight.w200,
               color: Colors.red,
                 ),
               ),
               ElevatedButton(
                   onPressed: () => Navigator.pop(context),
                    child: Text("Back")
               ),
             ],
           ),
         )
       );

  }

}