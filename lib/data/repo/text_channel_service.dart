import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class TextChannelService {
  static final _instance = TextChannelService._internal();
  factory TextChannelService() => _instance;
  TextChannelService._internal();

  Future<TextChannelData> createTextChannel(
    int? groupId,
    String? topic,
    bool isArchived,
  ) async {
    final result = await db.createTextChannel(groupId, topic, isArchived);
    return result.first;
  }

  Selectable<TextChannelData> getAllTextChannels() {
    return db.getTextChannelsAll();
  }

  Selectable<TextChannelData?> getTextChannelById(int id) {
    return db.getTextChannelById(id);
  }

  Future<bool> updateTextChannel(int id, int? groupId, String? topic) async {
    return await db.updateTextChannel(groupId, topic, id) > 0;
  }

  Future<bool> updateTextChannelArchiveStatus(
    int id,
    bool isArchived,
    DateTime? archivedAt,
  ) async {
    return await db.updateTextChannelArchiveStatus(
          isArchived,
          archivedAt!.microsecondsSinceEpoch.toDouble(),
          id,
        ) >
        0;
  }

  Future<int> deleteTextChannel(int id) async {
    return await db.deleteTextChannelById(id);
  }
}
