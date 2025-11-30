import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/health_record.dart';

class DatabaseHelper {
  static Database? _database;
  static const String table = 'health_records';

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'health_mate.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $table (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT,
        steps INTEGER,
        calories INTEGER,
        water INTEGER
      )
    ''');
    // Add dummy data
    await db.insert(table, {'date': '2025-11-01', 'steps': 5000, 'calories': 200, 'water': 1500});
    await db.insert(table, {'date': '2025-11-02', 'steps': 6000, 'calories': 300, 'water': 2000});
    await db.insert(table, {'date': '2025-11-08', 'steps': 7000, 'calories': 400, 'water': 2500});
  }

  // CRUD Operations
  Future<int> insert(HealthRecord record) async {
    Database db = await database;
    return await db.insert(table, record.toMap());
  }

  Future<List<HealthRecord>> getAll() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query(table, orderBy: 'date DESC');
    return List.generate(maps.length, (i) => HealthRecord.fromMap(maps[i]));
  }

  Future<List<HealthRecord>> getByDate(String date) async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query(table, where: 'date = ?', whereArgs: [date]);
    return List.generate(maps.length, (i) => HealthRecord.fromMap(maps[i]));
  }

  Future<int> update(HealthRecord record) async {
    Database db = await database;
    return await db.update(table, record.toMap(), where: 'id = ?', whereArgs: [record.id]);
  }

  Future<int> delete(int id) async {
    Database db = await database;
    return await db.delete(table, where: 'id = ?', whereArgs: [id]);
  }

  // For dashboard: Today's summary
  Future<HealthRecord?> getTodaySummary() async {
    String today = DateTime.now().toIso8601String().split('T')[0];  // YYYY-MM-DD
    List<HealthRecord> records = await getByDate(today);
    if (records.isEmpty) return null;
    // Assuming one record per day for simplicity; sum if multiple
    return HealthRecord(
      date: today,
      steps: records.fold(0, (sum, r) => sum + r.steps),
      calories: records.fold(0, (sum, r) => sum + r.calories),
      water: records.fold(0, (sum, r) => sum + r.water),
    );
  }
}