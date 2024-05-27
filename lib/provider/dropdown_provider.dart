import 'package:flutter/foundation.dart';

class DropdownProvider extends ChangeNotifier{
  String? _selectedValue;

  String? get selectedValue => _selectedValue;

  set setSelectedValue(String value){
    _selectedValue = value;
    notifyListeners();
  }
}