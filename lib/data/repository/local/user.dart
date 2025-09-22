import 'package:mob_disocrd/data/repository/local/dbhelper.dart';
import 'package:sqlbrite/sqlbrite.dart';

class UserRepo {
  final tablename = 'user';
  Future<void> init() async {
    final db = DatabaseHelper.instance;
    db?.execute('''
        create table if not exists $tablename (
            id integer primary key autoincrement,
            username         varchar(50)                           not null unique,
            email            varchar(100)                          not null unique,
            full_name        varchar(100),
            profile_pic      varchar(255),
            is_main          boolean     default false             not null,
            bio              text,
            created_at       timestamp   default current_timestamp not null,
            updated_at       timestamp   default current_timestamp not null,
            color_code       VARCHAR(7)  default '#FFFFFF',
            background_color VARCHAR(30) default 'white',
            background_pic   TEXT        default NULL
        )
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
