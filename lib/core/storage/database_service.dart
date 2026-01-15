// import 'package:path/path.dart';
// import 'package:sqflite/sqflite.dart';
// import '../constants/app_constants.dart';
//
// class DatabaseService {
//   static Database? _database;
//
//   Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await _initDatabase();
//     return _database!;
//   }
//
//   Future<Database> _initDatabase() async {
//     final dbPath = await getDatabasesPath();
//     final path = join(dbPath, AppConstants.databaseName);
//
//     return await openDatabase(
//       path,
//       version: AppConstants.databaseVersion,
//       onCreate: _onCreate,
//       onUpgrade: _onUpgrade,
//     );
//   }
//
//   Future<void> _onCreate(Database db, int version) async {
//     // Create Users table
//     await db.execute('''
//       CREATE TABLE ${AppConstants.usersTable} (
//         id INTEGER PRIMARY KEY,
//         name TEXT NOT NULL,
//         email TEXT NOT NULL UNIQUE,
//         phone TEXT,
//         website TEXT,
//         created_at TEXT DEFAULT CURRENT_TIMESTAMP
//       )
//     ''');
//
//     // Create Posts table
//     await db.execute('''
//       CREATE TABLE ${AppConstants.postsTable} (
//         id INTEGER PRIMARY KEY,
//         user_id INTEGER NOT NULL,
//         title TEXT NOT NULL,
//         body TEXT NOT NULL,
//         created_at TEXT DEFAULT CURRENT_TIMESTAMP,
//         FOREIGN KEY (user_id) REFERENCES ${AppConstants.usersTable} (id)
//       )
//     ''');
//   }
//
//   Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
//     // Handle database migrations here
//   }
//
//   // Generic CRUD operations
//   Future<int> insert(String table, Map<String, dynamic> data) async {
//     final db = await database;
//     return await db.insert(table, data, conflictAlgorithm: ConflictAlgorithm.replace);
//   }
//
//   Future<List<Map<String, dynamic>>> query(
//     String table, {
//     String? where,
//     List<dynamic>? whereArgs,
//     String? orderBy,
//     int? limit,
//     int? offset,
//   }) async {
//     final db = await database;
//     return await db.query(
//       table,
//       where: where,
//       whereArgs: whereArgs,
//       orderBy: orderBy,
//       limit: limit,
//       offset: offset,
//     );
//   }
//
//   Future<int> update(
//     String table,
//     Map<String, dynamic> data, {
//     String? where,
//     List<dynamic>? whereArgs,
//   }) async {
//     final db = await database;
//     return await db.update(table, data, where: where, whereArgs: whereArgs);
//   }
//
//   Future<int> delete(
//     String table, {
//     String? where,
//     List<dynamic>? whereArgs,
//   }) async {
//     final db = await database;
//     return await db.delete(table, where: where, whereArgs: whereArgs);
//   }
//
//   Future<void> clearTable(String table) async {
//     final db = await database;
//     await db.delete(table);
//   }
//
//   Future<void> close() async {
//     final db = await database;
//     await db.close();
//     _database = null;
//   }
// }
