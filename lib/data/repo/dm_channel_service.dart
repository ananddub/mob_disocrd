import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class DmChannelService {
  static final _instance = DmChannelService._internal();
  factory DmChannelService() => _instance;
  DmChannelService._internal();

  Future<DmChannelData> createDmChannel({
    String? name,
    String? icon,
    int? ownerId,
    bool isGroup = false,
    String? lastMessageId,
    int? lastMessageAt,
  }) async {
    final result = await db.createDmChannel(
      name,
      icon,
      ownerId,
      isGroup,
      lastMessageId,
      lastMessageAt,
    );
    return result.first;
  }

  Selectable<DmChannelData> getAllDmChannels() {
    return db.getAllDmChannels();
  }

  Selectable<DmChannelData?> getDmChannelById(int id) {
    return db.getDmChannelById(id);
  }

  Selectable<DmChannelData> getDmChannelsByOwnerId(int ownerId) {
    return db.getDmChannelsByOwnerId(ownerId);
  }

  Future<int> updateDmChannel({
    required int id,
    String? name,
    String? icon,
    String? lastMessageId,
    int? lastMessageAt,
  }) async {
    return await db.updateDmChannel(
      name,
      icon,
      lastMessageId,
      lastMessageAt,
      id,
    );
  }

  Future<int> deleteDmChannel(int id) async {
    return await db.deleteDmChannel(id);
  }

  Future<int> softDeleteDmChannel(int id) async {
    return await db.softDeleteDmChannel(id);
  }
}
