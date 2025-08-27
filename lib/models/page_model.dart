import 'package:calorie_app/homepage.dart';
import 'package:calorie_app/pages/pantry_page.dart';
import 'package:flutter/material.dart';

class PageModel extends ChangeNotifier {
  Widget currentPage = Homepage();

  final int homepage = 0;
  final int pantryPage = 1;

  void getPage(int selectedPage) {
    switch (selectedPage) {
      case 0:
        currentPage = Homepage();
      case 1:
        currentPage = PantryPage();
      default:
        currentPage = Homepage();
    }
    notifyListeners();
  }
}
