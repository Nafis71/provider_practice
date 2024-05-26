import 'package:flutter/foundation.dart';

class OpacityProvider extends ChangeNotifier{
  double _opacityValue  = 1.0;

  double get opacityValue => _opacityValue;

  set setOpacity(double value){
    _opacityValue = value;
    notifyListeners();
  }

}