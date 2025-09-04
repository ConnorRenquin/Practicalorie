import 'package:calorie_app/database_helper.dart';
import 'package:calorie_app/objects/calorie_item.dart';
import 'package:sqflite/sqflite.dart';

class CalorieItemsDAO {
  DatabaseHelper databaseHelper = DatabaseHelper();
  final String calorieItemsTable = "calorie_items";

  String? _errorMessage;

  // Simple getters
  bool get hasError => _errorMessage != null;
  String get errorMessage => _errorMessage ?? '';

  static final String table = '''
    CREATE TABLE calorie_items (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      calories INTEGER NOT NULL,
      date TEXT,
      created_at TEXT,
      brand TEXT,
      categories TEXT,
      quantity TEXT,
      barcode TEXT,
      thumbnail_url TEXT,
      carbs REAL,
      protein REAL,
      fat REAL,
      saturated_fat REAL,
      sugars REAL,
      salt REAL
    )
    ''';

  Future<List<CalorieItem>> get calorieItems => getCalorieItems();

  Future<List<CalorieItem>> getCalorieItems() async {
    try {
      Database db = await databaseHelper.database;
      List<Map<String, dynamic>> items = await db.query(
        calorieItemsTable,
        orderBy: 'name ASC',
      );
      return items.map((item) => CalorieItem.fromMap(item)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> insertCalorieItem(CalorieItem calorieItem) async {
    try {
      Database db = await databaseHelper.database;
      Map<String, dynamic> itemMap = calorieItem.toMap();
      // Remove id if null to avoid issues with auto-increment
      if (itemMap['id'] == null) itemMap.remove('id');
      await db.insert(calorieItemsTable, itemMap);
    } catch (e) {
      print(e);
    }
  }

  Future<void> removeCalorieItem(int id) async {
    try {
      Database db = await databaseHelper.database;
      await db.delete(calorieItemsTable, where: "id = ?", whereArgs: [id]);
    } catch (e) {
      print(e);
    }
  }

  Future<void> updateCalorieItem(CalorieItem calorieItem) async {
    if (calorieItem.id == null) return;
    try {
      Database db = await databaseHelper.database;
      await db.update(
        calorieItemsTable,
        calorieItem.toMap(),
        where: "id = ?",
        whereArgs: [calorieItem.id],
      );
    } catch (e) {
      print(e);
    }
  }
}
