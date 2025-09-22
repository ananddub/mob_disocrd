import 'package:mob_disocrd/data/repository/local/dbhelper.dart';
import 'package:sqlbrite/sqlbrite.dart';

class TextChannel {
  final tablename = 'text_channel';
  Future<void> init() async {
    final db = DatabaseHelper.instance;
    db?.execute('''
        create table if not exists $tablename (
             id integer primary key autoincrement,
            group_id int references text_group(id) on delete cascade,
            topic       varchar(100),
            isArchived  boolean   default false             not null,
            archived_at timestamp,
            created_at  timestamp default current_timestamp not null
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

  Future<int?> create(Map<String, dynamic> data) async {
    final db = DatabaseHelper.instance;
    return await db?.insert(tablename, data);
  }

  Stream<List<Map<String, dynamic>>> getAll() async* {
    final db = DatabaseHelper.instance;
    yield* db!.createQuery(tablename).mapToList((x) => x);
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
}
