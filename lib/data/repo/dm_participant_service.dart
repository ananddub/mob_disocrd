import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class DmParticipantService {
  static final _instance = DmParticipantService._internal();
  factory DmParticipantService() => _instance;
  DmParticipantService._internal();

  Future<DmParticipantData> createDmParticipant({
    required int dmChannelId,
    required int userId,
    String? lastReadMessageId,
  }) async {
    final result = await db.createDmParticipant(dmChannelId, userId, lastReadMessageId);
    return result.first;
  }

  Selectable<DmParticipantData> getAllDmParticipants() {
    return db.getAllDmParticipants();
  }

  Selectable<DmParticipantData> getDmParticipantsByChannelId(int dmChannelId) {
    return db.getDmParticipantsByChannelId(dmChannelId);
  }

  Selectable<DmParticipantData> getDmParticipantsByUserId(int userId) {
    return db.getDmParticipantsByUserId(userId);
  }

  Future<int> updateDmParticipant({
    required int id,
    String? lastReadMessageId,
  }) async {
    return await db.updateDmParticipant(lastReadMessageId, id);
  }

  Future<int> deleteDmParticipant(int id) async {
    return await db.deleteDmParticipant(id);
  }
}
