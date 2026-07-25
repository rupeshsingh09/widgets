
import 'package:flutter/cupertino.dart';
// global state m change notifier ka use krna hoga tb hm value de payenge esme
class CounterProvider extends ChangeNotifier {
  int _count = 0;  // underscore _ lgane se private bn jata h means eske bahar use nh kr skte

//getvalue    ye fun. banye h hm kyuki upar count ko private kiye te to usko direct use nh kr skte to esliye fun. bna kr  fun. ki help se use krenge
int getCount() => _count;


  //event or fun. bnaye h ,,  jo kam h uske liye fun. bnyenge jaise yha increment ka kam h to increment ka fun. bna diye
void incrementCount(){
  _count++;

  //  notifylisteners ko call kiye h eske help se jb v data m change aayega ye observe krega
  notifyListeners();
  if(_count>0) {
    _count--;
    notifyListeners();
  }


}

}