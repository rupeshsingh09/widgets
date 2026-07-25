import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rs/add_data_page.dart';
import 'package:flutter_rs/list_map_provider.dart';
import 'package:provider/provider.dart';

class ListPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ListMap'),
      ),
      body: Consumer<ListMapProvider>(
        builder: (ctx, provider, __) {
          var allData = provider.getData();
          return allData.isNotEmpty ? ListView.builder(
              itemCount: allData.length,
              itemBuilder: (_, index){
            return ListTile(
              title: Text('${allData[index]['title']}'),
              subtitle: Text('${allData[index]['mobNo']}'),
              trailing: SizedBox(
                width: 120,
                child: Row(
                  children: [
                    IconButton(onPressed: () {   // why we use read see in copy
                      context.read<ListMapProvider>().updataData({
                        "title" : "Updated Contact",    // jo data update krna h vh data denge
                        "mobNo" : "8931075551"
                      }, index);
                    }, icon: Icon(Icons.edit)),
                    IconButton(onPressed: () {
                      context.read<ListMapProvider>().deleteData(index);
                    },
                    icon: Icon(Icons.delete, color: Colors.red,)
                    )
                  ],
                ),
              ),
            );
          }) : Center(child: Text('No contact yet!'),);

        },
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => AddDataPage(),
            ),
            );
          },
        child: Icon(Icons.add),
    ),
    );

  }

}