import 'package:mob_disocrd/data/repository/local/dbhelper.dart';
import 'package:sqlbrite/sqlbrite.dart';

class Message {
  final tablename = 'message';
  Future<void> init() async {
    final db = DatabaseHelper.instance;
    db?.execute('''
          create table if not exists $tablename (
              id                  INTEGER PRIMARY KEY AUTOINCREMENT,
              user_id int not null references user on delete cascade,
              sender_id int not null references user on delete cascade,
              reply_to_message_id int references message on delete set null,
              content             text                  not null,
              isRead              boolean default false not null,
              created_at         timestamp default current_timestamp not null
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
    await for (final query in db.createRawQuery(
      [tablename],
      """
        WITH max_messages AS (
            SELECT
                MIN(sender_id, user_id) AS user_a,
                MAX(sender_id, user_id) AS user_b,
                MAX(id) AS max_id
            FROM $tablename
            GROUP BY MIN(sender_id, user_id), MAX(sender_id, user_id)
        )
        SELECT m.* FROM $tablename m
        JOIN max_messages t ON m.id = t.max_id
        ORDER BY m.isRead ASC, m.created_at DESC;
    """,
      [],
    )) {
      yield await query();
    }
  }

  Stream<List<Map<String, dynamic>>> getUserById(int id) async* {
    final db = DatabaseHelper.instance;
    if (db == null) {
      yield [];
      return;
    }
    yield* db!
        .createQuery(
          tablename,
          where:
              '(user_id = ? AND sender_id = ?) OR (user_id = ? AND sender_id = ?)',
          whereArgs: [1, id, id, 1],
          orderBy: 'created_at ASC',
        )
        .mapToList((x) => x);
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
