import 'package:mob_disocrd/data/repository/local/dbhelper.dart';
import 'package:mob_disocrd/data/repository/local/user.dart';
import 'package:sqlbrite/sqlbrite.dart';

class Friend {
  final tablename = 'freind';

  Future<void> init() async {
    final db = DatabaseHelper.instance;
    db?.execute('''
          create table if not exists $tablename (
              id integer primary key autoincrement,
              user_id int  references user on delete cascade,
              friend_id int not null references user on delete cascade,
              is_accepted boolean default false not null,
              is_blocked  boolean default false not null,
              is_favorite boolean default false not null,
              is_rejected boolean default false not null,
              is_pending boolean default true not null,
              status varchar(50) not null,
              created_at timestamp default current_timestamp not null,
              updated_at timestamp default current_timestamp not null,
              unique (user_id, friend_id)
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
    if (db == null) {
      yield [];
      return;
    }
    yield* db!.createQuery(tablename).mapToList((x) => x);
  }

  Stream<List<Map<String, dynamic>>> getFreinds() async* {
    final db = DatabaseHelper.instance;
    if (db == null) {
      yield [];
      return;
    }
    final user = UserRepo().tablename;
    await for (final query in db.createRawQuery(
      [tablename, user],
      '''
            select u.* from $tablename f
                left join $user u on u.id = f.user_id
            where f.friend_id = (select id from $user where is_main=true ) and u.is_main = false and
                f.is_accepted = true and f.is_blocked = false and f.is_rejected = false
            order by f.created_at desc;
        ''',
      [],
    ))
      ;
  }

  Stream<Map<String, dynamic>?> getById(int id) async* {
    final db = DatabaseHelper.instance;
    if (db == null) {
      yield null;
      return;
    }
    yield* db!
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
