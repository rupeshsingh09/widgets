import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rs/data/local/db_helper.dart';




class HomePage extends StatefulWidget {

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {

  // textfield banaye h to controller v banayenge
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();

  // ye blank notes banye h yhi p create hokr store hoga
  List<Map<String, dynamic>> allNotes = [];
  DBHelper? dbRef;
  String errorMsg = "";

  @override
  void initState() {
    super.initState();
    dbRef = DBHelper.getinstance;
    getNotes();

  }
  // getNote k nam se fun. banye h kyuki hme bar bar UI p reflect krna hoga to fun. bna diye
  void getNotes() async{
    allNotes = await dbRef!.getAllNotes();  // jo v notes aayega vo sb allNotes m assign hoga
    setState(() {

    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // all notes visible here
        title: Text('Notes'),
      ),

      body: allNotes.isNotEmpty ? ListView.builder(
          itemCount: allNotes.length,
          itemBuilder: (_, index){
            return ListTile( // list ki title k liye   jo ki DBHelper ki help se milega
              // id show krna ho tb
              leading: Text('${index+1}'),
              title: Text(allNotes[index][DBHelper.COLUMN_NOTE_TITLE]), // title k liye
              subtitle: Text(allNotes[index][DBHelper.COLUMN_NOTE_DESC]),  //subtitle k liye
              trailing: SizedBox(  // trailing m row ko liye h fir wrap kiye h sizebox  se kyuki bina kiye pura size le leta  esliye size fix krne k liye
                width: 50,  // ab jo icon banaye h uspe work krenge mtlb jb click kre to vh work v kre
                child: Row(
                  children: [
                    InkWell(
                        onTap: () {
                          showModalBottomSheet(
                              context: context, builder: (context) {
                            titleController.text = allNotes[index][DBHelper.COLUMN_NOTE_TITLE];
                            titleController.text = allNotes[index][DBHelper.COLUMN_NOTE_TITLE];
                            return getBottomSheetWidget(isUpdate: true,
                                sno :allNotes[index][DBHelper.COLUMN_NOTE_SNO] );
                          });
                        },
                        child: Icon(Icons.edit)),

                    InkWell(
                      onTap :() async {
                        bool check = await dbRef!.deleteNote(sno: allNotes[index][DBHelper.COLUMN_NOTE_SNO]);
                        if(check){
                          getNotes();
                        }
                      },
                      child: Icon(Icons.delete),), // delete vala kam krenge
                  ],
                ),
              ),
            );

          }) : Center(
        child: Text('No Notes yet!!'),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: ()async {
          String errorMsg = "";
          // note to be added from here
          //change
          showModalBottomSheet(
              context: context, builder: (context){
            titleController.clear();
            descController.clear();
            return getBottomSheetWidget();

          });


        },
        child: Icon(Icons.add),
      ),
    );
  }
// ye new fu. bnaye h kyuki upr bahut jida cide ho ta to yha likh diye jb v use hoga vha call kr lenge work same krega
  Widget getBottomSheetWidget({bool isUpdate = false, int sno = 0}){// dlete vala part h ye
    return Container(  // koi wiget return krna hota h esliye container ka use h yha to container hi return kiye h
      padding: EdgeInsets.all(11),     // for padding
      width: double.infinity,
      child: Column(
        children: [
      Text(isUpdate ? 'Upfate Note' : 'Add Notes', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900),),
      SizedBox(
        height: 21,
      ),
      // we use textfield for taking input from user & under this we use decoration
      TextField(
        controller: titleController,
        decoration: InputDecoration(
            hintText: "Enter title here",  // esse hint ayega
            label: Text('Title *'),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11)
            ),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11)
            )
        ),
      ),
      SizedBox(
        height: 21,
      ),
      TextField(
        controller: descController,
        maxLines: 5,
        decoration: InputDecoration(
            hintText: "Enter desc here",  // esse hint ayega
            label: Text('Desc *'),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11)
            ),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11)
            )
        ),
      ),
      SizedBox(
        height: 11,
      ),
      Row(
        children: [
      Expanded(
      child: OutlinedButton(
      style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(
      side: BorderSide(
        width:1,
      ),
    )),
    onPressed: () async{ // agr user add krna chahe to yha add kr skta h but uske liye code likhege , phle check krenge ki dono empty nh hoga tv add hoga data
    var title = titleController.text;
    var desc = descController.text;
    // condition
    if(title.isNotEmpty && desc.isNotEmpty){// agr empty nh hoga to data add hoga
    bool check = isUpdate ? await dbRef!.updateNotes(mTitle: title, mDesc: desc, sno: sno) : await dbRef!.addNote(mTitle: title, mDesc: desc);


    if(check){  // agr notes fill kr denge to data add ho jayega
    getNotes();
    }
    Navigator.pop(context);
    } else {
    errorMsg = "*Please fill all the required field ";
    setState(() {

    });
    }
    // jaise hi 1st data enter hua to dubara agr data entry k liye aayege to eske help se box clear milega
    titleController.clear();
    descController.clear();

    }, child: Text(isUpdate ? 'Update Note' : 'Add Notes')),
    ),
    SizedBox(
    width: 19,
    ),

    Expanded(
    child: OutlinedButton(
    style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(
    side: BorderSide(
    width: 1,
    )
    )),
    onPressed: (){
    Navigator.pop(context);  // cancel krne pe pop ho jayega

    }, child: Text('cancel')),

    ),



    ],
    ),
    Expanded(child: Padding(
    padding: const EdgeInsets.all(8.0),
    child: Text(errorMsg),
    ),
    )


    ],
    ),

    );
    }
}
