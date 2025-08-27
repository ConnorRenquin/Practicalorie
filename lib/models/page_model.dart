import 'package:calorie_app/pages/overview_page.dart';
import 'package:calorie_app/pages/pantry_page.dart';
import 'package:flutter/material.dart';

class PageModel extends ChangeNotifier {
  Widget currentPage = OverviewPage();

  final int overviewPage = 0;
  final int pantryPage = 1;

  void getPage(int selectedPage) {
    switch (selectedPage) {
      case 0:
        currentPage = OverviewPage();
      case 1:
        currentPage = PantryPage();
      default:
        currentPage = OverviewPage();
    }
    notifyListeners();
  }
}
