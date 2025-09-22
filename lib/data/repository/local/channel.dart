import 'package:mob_disocrd/data/repository/local/dbhelper.dart';
import 'package:sqlbrite/sqlbrite.dart';

class Channel {
  final tablename = 'channel';
  Future<void> init() async {
    final db = DatabaseHelper.instance;

    db?.execute('''
          create table if not exists $tablename (
              id          integer primary key autoincrement,
              unique_id   varchar(50) not null unique,
              name        varchar(100)                        not null,
              pic         varchar(255),
              position    int            default 0 not null,
              description text,
              group_id    int                       default null,
              created_at  timestamp default current_timestamp not null,
              updated_at  timestamp default current_timestamp not null
          );
          ''');
  }

  Future<void> drop() async {
    final db = DatabaseHelper.instance;
    db?.execute('DROP TABLE IF EXISTS $tablename;');
  }

  Future<void> truncate() async {
    final db = DatabaseHelper.instance;
    db?.execute('TRUNCATE TABLE $tablename;');
  }

  Future<int?> create(Map<String, dynamic> paramdata) async {
    final db = DatabaseHelper.instance;
    await db!.insert(tablename, paramdata);
    final data = await db!.query(tablename, orderBy: 'position');
    for (var i = 0; i < data.length; i++) {
      final channel = data[i];
      await db.update(
        tablename,
        {'position': i},
        where: 'id = ?',
        whereArgs: [channel['id']],
      );
    }
  }

  Stream<List<Map<String, dynamic>>> getAll() async* {
    final db = DatabaseHelper.instance;
    yield* db!
        .createQuery(tablename, orderBy: 'position ASC')
        .mapToList((x) => x);
  }

  Stream<Map<String, dynamic>?> getById(int id) async* {
    final db = DatabaseHelper.instance;
    if (db == null) {
      yield null;
      return;
    }
    yield* db
        .createQuery(tablename, where: 'id = ?', whereArgs: [id])
        .mapToList((x) => x)
        .map((list) => list.isNotEmpty ? list.first : null);
  }

  Future<int?> update(int id, Map<String, dynamic> data) async {
    final db = DatabaseHelper.instance;
    return await db?.update(tablename, data, where: 'id = ?', whereArgs: [id]);
  }

  Future<int?> delete(int id) async {
    final db = DatabaseHelper.instance;
    return await db?.delete(tablename, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> updatePositions(List<dynamic> data) async {
    final db = DatabaseHelper.instance;
    for (var i = 0; i < data.length; i++) {
      final channel = data[i];
      await db?.update(
        tablename,
        {'position': i},
        where: 'id = ?',
        whereArgs: [channel.id],
      );
    }
  }
}
