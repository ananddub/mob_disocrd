import 'package:flutter/material.dart';
import 'package:sqlbrite/sqlbrite.dart';
import 'package:sqflite/sqflite.dart';

// ===== Database Helper =====
class DatabaseHelpers {
  static final DatabaseHelpers instance = DatabaseHelpers._internal();
  Database? _db;
  BriteDatabase? _briteDb;

  DatabaseHelpers._internal();

  Future<BriteDatabase> get db async {
    if (_briteDb != null) return _briteDb!;
    _db = await openDatabase(
      'counter.db',
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
            CREATE TABLE counter(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              value INTEGER
            )
          ''');
        await db.insert('counter', {'value': 0});
      },
    );
    // Log the path
    print('Database path: ${_db!.path}');
    _briteDb = BriteDatabase(_db!);
    return _briteDb!;
  }
}

// ===== Counter Repository =====
class CounterRepository {
  final DatabaseHelpers _helper = DatabaseHelpers.instance;

  Stream<int> watchCounter() async* {
    final db = await _helper.db;
    yield* db
        .createRawQuery(['counter'], 'SELECT * FROM counter where value > 5')
        .mapToOne((row) => row['value'] as int);
  }

  // Increment counter
  Future<void> increment() async {
    await _updateCounter(1);
  }

  // Decrement counter
  Future<void> decrement() async {
    await _updateCounter(-1);
  }

  // Reset counter
  Future<void> reset() async {
    final briteDb = await _helper.db;
    await briteDb.update('counter', {'value': 0});
  }

  // Internal helper
  Future<void> _updateCounter(int change) async {
    final briteDb = await _helper.db;
    final current = await briteDb.query('counter', limit: 1);
    if (current.isNotEmpty) {
      final value = current.first['value'] as int;
      await briteDb.update('counter', {'value': value + change});
    }
  }
}

// ===== Flutter UI =====

class CounterPage extends StatelessWidget {
  final CounterRepository repo = CounterRepository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SqlBrite Counter")),
      body: Center(
        child: StreamBuilder<int>(
          stream: repo.watchCounter(),
          builder: (context, snapshot) {
            final count = snapshot.data ?? 0;
            return Text('$count', style: TextStyle(fontSize: 50));
          },
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ElevatedButton(onPressed: repo.increment, child: Text("Increment")),
            ElevatedButton(onPressed: repo.decrement, child: Text("Decrement")),
            ElevatedButton(onPressed: repo.reset, child: Text("Reset")),
          ],
        ),
      ),
    );
  }
}
