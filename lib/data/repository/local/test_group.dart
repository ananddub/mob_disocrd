import 'package:mob_disocrd/data/repository/local/dbhelper.dart';

class TextGroupRepo {
  final tablename = 'text_group';
  Future<void> init() async {
    final db = DatabaseHelper.instance;
    db?.execute('''
        create table if not exists $tablename (
                id serial primary key,
                channel_id varchar(255)  not null,
                topic varchar(255) not null,
                created_at timestamp default current_timestamp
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

  Future<List<Map<String, dynamic>>?> getById(int id) async {
    final db = DatabaseHelper.instance;
    return await db?.query(tablename, where: 'channel_id = ?', whereArgs: [id]);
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
