
import 'package:path/path.dart';
import 'package:medicine_reminder_app/model/medicine_model.dart';
import 'package:sqflite/sqflite.dart';

class MedicineDB {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'medicine.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE medicines(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            dose TEXT,
            time TEXT
          )
        ''');
      },
    );
  }

  Future<void> insertMedicine(Medicine med) async {
    final db = await database;
    await db.insert('medicines', med.toMap());
  }

  Future<List<Medicine>> fetchMedicines() async {
    final db = await database;
    final data = await db.query('medicines', orderBy: 'time ASC');
    return data.map((e) => Medicine.fromMap(e)).toList();
  }
}
