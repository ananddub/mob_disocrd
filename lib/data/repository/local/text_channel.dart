import 'package:mob_disocrd/data/repository/local/dbhelper.dart';

class TextChannel {
  final tablename = 'text_channel';
  Future<void> init() async {
    final db = DatabaseHelper.instance;
    db?.execute('''
          create table if not exists $tablename (
              id serial primary key,
              channel_id int not null references channel on delete cascade,
              topic       varchar(100),
              isArchived  boolean default false not null,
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

  Future<List<Map<String, dynamic>>?> getAll() async {
    final db = DatabaseHelper.instance;
    return await db?.query(tablename);
  }

  Future<Map<String, dynamic>?> getById(int id) async {
    final db = DatabaseHelper.instance;
    final result = await db?.query(tablename, where: 'id = ?', whereArgs: [id]);
    return result?.isNotEmpty == true ? result!.first : null;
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
