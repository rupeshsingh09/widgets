import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rs/list_map_provider.dart';
import 'package:provider/provider.dart';

class AddDataPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Note'),
      ),
      body: Center(
        child: IconButton(
            onPressed: () {
    context.read<ListMapProvider>().addData({
    "title" : "Contact Name",
    "mobNo" : "7355515098"
    });
    },
    icon:  Icon(Icons.add),
      ),
    ),
    );

  }

}