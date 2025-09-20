import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:sqlbrite/sqlbrite.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static BriteDatabase? briteDatabase;
  static BriteDatabase get db => briteDatabase!;
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();
  static BriteDatabase? get instance => briteDatabase;
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    briteDatabase = BriteDatabase(_database!);
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'app.db');
    debugPrint("your path $path");

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          'create table if not exists tmp (id TEXT PRIMARY KEY)',
        );
      },
    );
  }
}
