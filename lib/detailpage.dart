import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class detailpage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Details'),
      ),
      body: Container(
        child: Hero(
          tag: 'backgroud',
          child: Image.asset('assets/images/2.jpg'),
        ),
      ),
    );


  }

}