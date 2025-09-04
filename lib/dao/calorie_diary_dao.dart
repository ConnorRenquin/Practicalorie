import 'package:calorie_app/database_helper.dart';
import 'package:sqflite/sqflite.dart';

class CalorieDiaryEntry {
  final int? id;
  final int itemId;
  final String date;
  final String createdAt;

  CalorieDiaryEntry({
    this.id,
    required this.itemId,
    required this.date,
    required this.createdAt,
  });

  factory CalorieDiaryEntry.fromMap(Map<String, dynamic> map) {
    return CalorieDiaryEntry(
      id: map['id'] as int?,
      itemId: map['item_id'] as int,
      date: map['date'] as String,
      createdAt: map['created_at'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'item_id': itemId,
      'date': date,
      'created_at': createdAt,
    };
  }
}

class CalorieDiaryDAO {
  DatabaseHelper databaseHelper = DatabaseHelper();
  final String calorieDiaryTable = "calorie_diary";

  static final String table = '''
    CREATE TABLE calorie_diary (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      item_id INTEGER NOT NULL,
      date TEXT NOT NULL,
      created_at TEXT NOT NULL,
      FOREIGN KEY(item_id) REFERENCES calorie_items(id)
    )
    ''';

  Future<List<CalorieDiaryEntry>> getCalorieDiaryEntries() async {
    try {
      Database db = await databaseHelper.database;
      List<Map<String, dynamic>> items = await db.query(
        calorieDiaryTable,
        orderBy: 'date DESC, created_at DESC',
      );
      return items.map((item) => CalorieDiaryEntry.fromMap(item)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> insertCalorieDiaryEntry(CalorieDiaryEntry entry) async {
    try {
      Database db = await databaseHelper.database;
      await db.insert(calorieDiaryTable, entry.toMap());
    } catch (e) {
      print(e);
    }
  }

  Future<void> removeCalorieDiaryEntry(int id) async {
    try {
      Database db = await databaseHelper.database;
      await db.delete(calorieDiaryTable, where: "id = ?", whereArgs: [id]);
    } catch (e) {
      print(e);
    }
  }

  Future<List<CalorieDiaryEntry>> getCalorieDiaryEntriesByDate(String date) async {
    try {
      Database db = await databaseHelper.database;
      List<Map<String, dynamic>> items = await db.query(
        calorieDiaryTable,
        where: 'date = ?',
        whereArgs: [date],
        orderBy: 'created_at DESC',
      );
      return items.map((item) => CalorieDiaryEntry.fromMap(item)).toList();
    } catch (e) {
      return [];
    }
  }
}
