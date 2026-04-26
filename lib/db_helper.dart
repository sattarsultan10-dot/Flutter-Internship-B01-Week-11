import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';

class DbHelper {
  static Database? _db; // static variable to store database.
  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  static Future<Database> initDB() async {
    //This is where you database is created and prepared.
    final path = join(await getDatabasesPath(), 'locations.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE history(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            latitude REAL,
            longitude REAL,
            event TEXT,
            time TEXT
          )
        ''');
      },
    );
  }

  static Future insert(double lat, double lng, String event) async {
    // Now our app can store the data.
    final db = await database;

    await db.insert('history', {
      'latitude': lat,
      'longitude': lng,
      'event': event,
      'time': DateTime.now().toString(),
    });
  }
}
