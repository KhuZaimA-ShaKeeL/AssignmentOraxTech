import 'package:assignmentoraxtech/Models/UserModels.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
class Listsprovider extends ChangeNotifier{
  List<Usermodel> _Messages=[];
  List get Messages => _Messages;
  setLists(List<Usermodel> val){
    _Messages=val;
    notifyListeners();
  }
}