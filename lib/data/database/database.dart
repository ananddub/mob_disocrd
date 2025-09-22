import 'dart:io';

import 'package:drift/native.dart';
import 'package:drift/drift.dart';

import 'package:path/path.dart' as p;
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
  },
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'discord.sqlite'));
    return NativeDatabase(file);
  });
}
