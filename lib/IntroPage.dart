import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rs/main.dart';
import 'package:flutter_rs/ProfileScreen.dart';


class IntroPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Intro'),
      ),
          body: Column(
            children: [
              Text('Rupesh', style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.w300,
              ),),
              SizedBox(
                height: 11,
              ),
              ElevatedButton(
                  onPressed: (){

                    Navigator.push(context,
                        MaterialPageRoute(
                          builder: (context) => ProfileScreen(),
                    ));
                  },
                  child: Text('Next'))
            ],
          ),

    );
  }
  
}