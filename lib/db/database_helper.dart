import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/cycle_log.dart';

class DatabaseHelper {
  static final _dbName = 'periodTracker.db';
  static final _dbVersion = 1;

  static final table = 'cycle_logs';

  static final columnId = 'id';
  static final columnStartDate = 'startDate';
  static final columnEndDate = 'endDate';
  static final columnFlowLevel = 'flowLevel';
  static final columnSymptoms = 'symptoms';
  static final columnMood = 'mood';

  static Database? _database;

  Future<Database> get database async {
    return _database ??= await _initDB();
  }

  _initDB() async {
    String path = join(await getDatabasesPath(), _dbName);
    return await openDatabase(path, version: _dbVersion, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $table (
        $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnStartDate TEXT NOT NULL,
        $columnEndDate TEXT NOT NULL,
        $columnFlowLevel TEXT,
        $columnSymptoms TEXT,
        $columnMood TEXT
      )
    ''');
  }

  Future<int> insertCycle(CycleLog log) async {
    final db = await database;
    return await db.insert(table, log.toMap());
  }

  Future<List<CycleLog>> fetchAllCycles() async {
    final db = await database;
    final maps = await db.query(table);
    return List.generate(maps.length, (i) {
      return CycleLog(
        id: maps[i]['id'] as int,
        startDate: DateTime.parse(maps[i]['startDate'] as String),
        endDate: DateTime.parse(maps[i]['endDate'] as String),
        flowLevel: maps[i]['flowLevel'] as String,
        symptoms: maps[i]['symptoms'] as String,
        mood: maps[i]['mood'] as String,
      );
    });
  }
}