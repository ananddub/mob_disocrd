import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

@DriftDatabase(
  include: {
    'tables/user.drift',
    'tables/message.drift',
    'tables/friend.drift',
    'tables/channel.drift',
    'tables/text_channel.drift',
    'tables/voice_channel.drift',
    'tables/text_message.drift',
    'tables/voice_chat.drift',
    'tables/channel_member.drift',
    'tables/permission.drift',
    'tables/role.drift',
    'tables/text_group.drift',
    'tables/sync.drift',
    'tables/counter.drift',
    'tables/server.drift',
    'tables/server_member.drift',
    'tables/member_role.drift',
    'tables/channel_permission.drift',
    'tables/message_attachment.drift',
    'tables/message_reaction.drift',
    'tables/message_mention.drift',
    'tables/dm_channel.drift',
    'tables/dm_participant.drift',
    'tables/invite.drift',
    'tables/ban.drift',
    'tables/emoji.drift',
    'tables/voice_state.drift',
    'tables/user_presence.drift',
    'tables/audit_log.drift',
  },
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

QueryExecutor _openConnection() {
  if (Platform.isAndroid ||
      Platform.isIOS ||
      Platform.isLinux ||
      Platform.isMacOS ||
      Platform.isWindows) {
    final db = LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final path = '${dbFolder.path}/main.sqlite';
      return NativeDatabase(File(path));
    });
    return db;
  } else {
    return driftDatabase(
      name: 'discord_db',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.dart.js'),
      ),
    );
  }
}
