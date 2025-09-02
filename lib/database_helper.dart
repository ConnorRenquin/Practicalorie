import 'package:calorie_app/dao/calorie_items_dao.dart';
import 'package:calorie_app/models/custom_calorie_items_model.dart';
import 'package:flutter/widgets.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static Database? _database;

  Future<Database> get database async {
    _database ??= await initialize();
    return _database!;
  }

  Future<Database> initialize() async {
    WidgetsFlutterBinding.ensureInitialized();
    String path = join(await getDatabasesPath(), 'calorie_app.db');
    var db = await openDatabase(
      path,
      version: 1,
      singleInstance: true,
      onCreate: onCreate,
      onOpen: (database) async {
        print(path);
        print("📂 Database opened");
      },
    );
    return db;
  }

  Future<void> onCreate(Database database, int version) async {
    print("on create");
    await database.execute(CalorieItemsDAO.table);
    // TODO Move to user_settings dao.
    await database.execute('''
      CREATE TABLE user_settings (
        id INTEGER PRIMARY KEY,
        daily_calorie_goal INTEGER NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');
  }

  Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }
}
