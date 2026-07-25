import 'dart:io';

import 'package:path/path.dart';

import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';
import 'package:path_provider/path_provider.dart';

class DBHelper{

  DBHelper._();  // singleton

  static final DBHelper getinstance = DBHelper._();
  //table note
  static final String TABLE_NOTE = "note";
  static final String COLUMN_NOTE_SNO = "s_no";
  static final String COLUMN_NOTE_TITLE= "title";
  static final String COLUMN_NOTE_DESC = "desc";


  Database? myDB; // myDB ek bar assign kiye h ur bar bar use krenge

  //db open

  Future<Database>getDB() async{

    myDB??= await openDB();   // same chij likha h niche comment vala but ye shortcut h
    return myDB!;

    /*if (myDB != null){ // jaise yha jarurt hua to use kr liye
    return myDB!;
  } else {
    myDB = await openDB();
    return myDB!;
  }*/
  }
  Future<Database> openDB() async {

    Directory appDir = await getApplicationDocumentsDirectory();

    String dbPath = join(appDir.path, "noteDB.db");
    // Delete existing database for testing purposes (remove in production!)
    if (await databaseExists(dbPath)) {
      await deleteDatabase(dbPath);
    }

    return await openDatabase(dbPath, onCreate:(db, version) async {
      // create all table
      await db.execute(
          "CREATE TABLE $TABLE_NOTE ("
              "$COLUMN_NOTE_SNO INTEGER PRIMARY KEY AUTOINCREMENT, "
              "$COLUMN_NOTE_TITLE TEXT, "
              "$COLUMN_NOTE_DESC TEXT)"
      );

      // yha hm bahut table bna skte h  db.exc....crete teble likh kr aage queery likh kr bna skte h but table name same nh hoga
      //  yha table bna skte h
      //
    }, version: 1);
  }

// now ab all queries banyenge
  // jo v queries likhna hoga uska alg alg fun. bna lenge , jaise yha insertion ka banye h
  // insertion
  Future<bool> addNote({required String mTitle, required String mDesc}) async{
    // db ko call krenge get ya oepn vala to yha hm get ko call krenge
    var db = await getDB();

    int rowsEffected = await db.insert(TABLE_NOTE, {
      COLUMN_NOTE_TITLE : mTitle,
      COLUMN_NOTE_DESC : mDesc,
    });
    return rowsEffected>0;


  }
// another part i.e. update and delete

  // update  data
  Future<List<Map<String, dynamic>>> getAllNotes() async{
    var db = await getDB();
    List<Map<String, dynamic>> mData = await db.query(TABLE_NOTE);

    return mData;

  }
// update data k fun. banayenge
  Future<bool> updateNotes({required String mTitle, required String mDesc, required int sno}) async{
    var db = await getDB();

    // kon sa update krna h, yha hme title ur desc dono krna ta esliye dono diye h
    int rowsEffected = await db.update(TABLE_NOTE, {
      COLUMN_NOTE_TITLE : mTitle,
      COLUMN_NOTE_DESC : mDesc
    }, where : "$COLUMN_NOTE_SNO = $sno");  // condition diye h

    return rowsEffected>0;

  }

// delete data
  Future<bool> deleteNote({required int sno}) async{
    var db = await getDB();
    // kon sa data delete krna h  vo condtion match krega to delete ho jayega
    int rowsEffected = await db.delete(TABLE_NOTE, where:"$COLUMN_NOTE_SNO = ?", whereArgs: ['$sno']);   // whereargs condition

    return rowsEffected>0;

  }
}
