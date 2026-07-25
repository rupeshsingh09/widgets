import 'package:flutter/cupertino.dart';

class ListMapProvider extends ChangeNotifier{

  List<Map<String, dynamic>> _mData = [];

  //yha 2 event banyenge ek data add krne ka ur ur dusra data fetch
// add data
void addData(Map<String, dynamic> data){
  //jaha value add krna h vh
  _mData.add(data);
  notifyListeners();
}
// update data  , jb data update krenge to index denge tv to pta chaelga kon se index p data update hoga
  void updataData(Map<String, dynamic> updatedData, int index){
  _mData[index] = updatedData;
  notifyListeners();  // jb hme update, add ,delete krna ho to hme notifyListeners use krna higa tv ye  work krega


  }
  // delete data
  void deleteData(int index){
  _mData.removeAt(index);    // delete krne k liye remove ek fun. hota h usko use kiye h
  notifyListeners();

  }
//get krne ke liye ek fun. banaye h jisme map pass kiye h
  //yha pe map type pe data store kr rhe h
  
List<Map<String, dynamic>> getData() => _mData;

}