import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class InviteService {
  static final _instance = InviteService._internal();
  factory InviteService() => _instance;
  InviteService._internal();

  Future<InviteData> createInvite({
    required String code,
    required int serverId,
    int? channelId,
    required int inviterId,
    int maxUses = 0,
    int uses = 0,
    int maxAge = 0,
    int temporary = 0,
    int? expiresAt,
  }) async {
    final result = await db.createInvite(
      code,
      serverId,
      channelId,
      inviterId,
      maxUses,
      uses,
      maxAge,
      temporary,
      expiresAt,
    );
    return result.first;
  }

  Selectable<InviteData> getAllInvites() {
    return db.getAllInvites();
  }

  Selectable<InviteData?> getInviteByCode(String code) {
    return db.getInviteByCode(code);
  }

  Selectable<InviteData> getInvitesByServerId(int serverId) {
    return db.getInvitesByServerId(serverId);
  }

  Selectable<InviteData> getInvitesByInviterId(int inviterId) {
    return db.getInvitesByInviterId(inviterId);
  }

  Future<int> updateInviteUses({required int id, required int uses}) async {
    return await db.updateInviteUses(uses, id);
  }

  Future<int> deleteInvite(int id) async {
    return await db.deleteInvite(id);
  }

  Future<int> softDeleteInvite(int id) async {
    return await db.softDeleteInvite(id);
  }
}
