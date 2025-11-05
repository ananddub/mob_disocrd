import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class ServerMemberService {
  static final _instance = ServerMemberService._internal();
  factory ServerMemberService() => _instance;
  ServerMemberService._internal();

  Future<ServerMemberData> createServerMember({
    required int serverId,
    required int userId,
    String? nickname,
    bool isMuted = false,
    bool isDeafened = false,
  }) async {
    final result = await db.createServerMember(
      serverId,
      userId,
      nickname,
      isMuted,
      isDeafened,
    );
    return result.first;
  }

  Selectable<ServerMemberData> getAllServerMembers() {
    return db.getAllServerMembers();
  }

  Selectable<ServerMemberData> getServerMembersByServerId(int serverId) {
    return db.getServerMembersByServerId(serverId);
  }

  Selectable<ServerMemberData?> getServerMemberById(int id) {
    return db.getServerMemberById(id);
  }

  Selectable<ServerMemberData?> getServerMemberByUserAndServer({
    required int serverId,
    required int userId,
  }) {
    return db.getServerMemberByUserAndServer(serverId, userId);
  }

  Future<int> updateServerMember({
    required int id,
    String? nickname,
    bool? isMuted,
    bool? isDeafened,
  }) async {
    return await db.updateServerMember(nickname, isMuted, isDeafened, id);
  }

  Future<int> deleteServerMember(int id) async {
    return await db.deleteServerMember(id);
  }

  Future<int> deleteServerMemberByUserAndServer({
    required int serverId,
    required int userId,
  }) async {
    return await db.deleteServerMemberByUserAndServer(serverId, userId);
  }
}
