import 'package:flutter/foundation.dart';

class FavouriteProvider extends ChangeNotifier {
  int selectedItem = 0;
  final List<int> _selectedItem = [];

  List<int> get getSelectedItem => _selectedItem;

  set setItem(int value) {
    _selectedItem.add(value);
    notifyListeners();
  }

  void removeItem(index) {
    _selectedItem.remove(index);
    notifyListeners();
  }
}
