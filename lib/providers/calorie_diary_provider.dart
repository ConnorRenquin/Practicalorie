import 'package:calorie_app/dao/calorie_diary_dao.dart';
import 'package:flutter/cupertino.dart';

class CalorieDiaryProvider extends ChangeNotifier {
  final CalorieDiaryDAO calorieDiaryDAO = CalorieDiaryDAO();
  List<CalorieDiaryEntry> diaryEntries = [];

  Future<void> loadData() async {
    try {
      List<CalorieDiaryEntry> newEntries = await calorieDiaryDAO.getCalorieDiaryEntries();
      if (!_areListsEqual(diaryEntries, newEntries)) {
        diaryEntries = newEntries;
        notifyListeners();
      }
    } catch (e) {
      print(e);
    }
  }

  bool _areListsEqual(List<CalorieDiaryEntry> a, List<CalorieDiaryEntry> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  Future<void> addDiaryEntry(CalorieDiaryEntry entry) async {
    try {
      await calorieDiaryDAO.insertCalorieDiaryEntry(entry);
      await loadData();
    } catch (e) {
      print(e);
    }
  }

  Future<void> removeDiaryEntry(int id) async {
    try {
      await calorieDiaryDAO.removeCalorieDiaryEntry(id);
      await loadData();
    } catch (e) {
      print(e);
    }
  }

  Future<List<CalorieDiaryEntry>> getEntriesByDate(String date) async {
    return await calorieDiaryDAO.getCalorieDiaryEntriesByDate(date);
  }
}
