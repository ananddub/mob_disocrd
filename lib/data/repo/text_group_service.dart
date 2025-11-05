import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class TextGroupService {
  static final _instance = TextGroupService._internal();
  factory TextGroupService() => _instance;
  TextGroupService._internal();

  Future<TextGroupData> createTextGroup(String channelId, String topic) async {
    final result = await db.createTextGroup(channelId, topic);
    return result.first;
  }

  Stream<List<TextGroupData>> getAllTextGroups() {
    return db.getTextGroupsAll().watch();
  }

  Selectable<TextGroupData?> getTextGroupById(int id) {
    return db.getTextGroupById(id);
  }

  Stream<TextGroupData?> getTextGroupByChannelId(String channelId) {
    return db.getTextGroupByChannelId(channelId).watchSingleOrNull();
  }

  Future<bool> updateTextGroup(int id, String channelId, String topic) async {
    return await db.updateTextGroup(channelId, topic, id) > 0;
  }

  Future<int> deleteTextGroup(int id) async {
    return await db.deleteTextGroupById(id);
  }

  Future<int> deleteTextGroupByChannelId(String channelId) async {
    return await db.deleteTextGroupByChannelId(channelId);
  }
}
