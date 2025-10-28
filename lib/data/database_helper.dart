import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'models/calculation_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'calculations.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase,
    );
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE calculations(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        mass REAL NOT NULL,
        velocity REAL NOT NULL,
        energy REAL NOT NULL,
        timestamp INTEGER NOT NULL
      )
    ''');
  }

  Future<int> insertCalculation(Calculation calculation) async {
    final db = await database;
    return await db.insert('calculations', calculation.toMap());
  }

  Future<List<Calculation>> getCalculations() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'calculations',
      orderBy: 'timestamp DESC',
    );
    return List.generate(maps.length, (i) => Calculation.fromMap(maps[i]));
  }

  Future<void> deleteCalculation(int id) async {
    final db = await database;
    await db.delete('calculations', where: 'id = ?', whereArgs: [id]);
  }
}