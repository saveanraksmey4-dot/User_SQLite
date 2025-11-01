import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  final String dbName = "user.db";
  final String tblName = "users";
  final String columnId = "id";
  final String columnName = "name";
  final String columnEmail = "email";
  final String columnDob = "dob";
  final String columnGender = "gender";
  final String columnStatus = "status";
  final String columnPhone = "phone";
  final String columnAddress = "address";

  //create singleton
  static final DatabaseHelper _instance = DatabaseHelper.internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper.internal();
  //end of the singleton

  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final String databasePath = await getDatabasesPath();
    final String path = join(databasePath, dbName);
    return await openDatabase(path, version: 1, onCreate: _createTable);
  }

  Future<void> _createTable(Database database, int version) async {
    await database.execute("""
        CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL,
        dob TEXT NOT NULL,
        gender TEXT NOT NULL,
        status TEXT NOT NULL,
        phone TEXT NOT NULL,
        address TEXT NOT NULL
      );
      """);
  }

  static Future<int> insertUser({required Map<String, dynamic> row}) async {
    //get database location
    final Database database = await DatabaseHelper().database;
    return await database.insert(DatabaseHelper().tblName, row);
  }

  static Future<List<Map<String, dynamic>>> getAllUsers() async {
    final Database database = await DatabaseHelper().database;
    return await database.query(DatabaseHelper().tblName);
  }

  static Future<Map<String, dynamic>?> getByIdUser({required int id}) async {
    final Database database = await DatabaseHelper().database;
    final result = await database.query(
      DatabaseHelper().tblName,
      where: "${DatabaseHelper().columnId} = ?",
      whereArgs: [id],
    );
    return !result.isEmpty ? result.first : null;
  }

  static Future<int> updateUser({
    required int id,
    required Map<String, dynamic> row,
  }) async {
    final Database database = await DatabaseHelper().database;
    return await database.update(
      DatabaseHelper().tblName,
      row,
      where: "${DatabaseHelper().columnId} = ?",
      whereArgs: [id],
    );
  }

  static Future<int> deleteUser({required int id}) async {
    final Database database = await DatabaseHelper().database;
    return await database.delete(
      DatabaseHelper().tblName,
      where: "${DatabaseHelper().columnId} = ?",
      whereArgs: [id],
    );
  }
}
