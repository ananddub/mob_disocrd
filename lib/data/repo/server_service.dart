import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class ServerService {
  static final _instance = ServerService._internal();
  factory ServerService() => _instance;
  ServerService._internal();

  Future<ServerData> createServer({
    required int id,
    required String name,
    String? icon,
    String? banner,
    String? description,
    required int ownerId,
    String region = 'auto',
    int memberCount = 1,
    bool isVerified = false,
    String? vanityUrl,
  }) async {
    final result = await db.createServer(
      id,
      name,
      icon,
      banner,
      description,
      ownerId,
      region,
      memberCount,
      isVerified,
      vanityUrl,
    );
    return result.first;
  }

  Selectable<ServerData> getAllServers() {
    return db.getAllServers();
  }

  Selectable<ServerData?> getServerById(int id) {
    return db.getServerById(id);
  }

  Selectable<ServerData?> getServerByOwnerId(int ownerId) {
    return db.getServerByOwnerId(ownerId);
  }

  Future<int> updateServer({
    required int id,
    required String name,
    String? icon,
    String? banner,
    String? description,
    String? region,
    String? vanityUrl,
  }) async {
    return await db.updateServer(
      name,
      icon,
      banner,
      description,
      region,
      vanityUrl,
      id,
    );
  }

  Future<int> updateServerMemberCount(int id, int memberCount) async {
    return await db.updateServerMemberCount(memberCount, id);
  }

  Future<int> deleteServer(int id) async {
    return await db.deleteServer(id);
  }

  Future<int> softDeleteServer(int id) async {
    return await db.softDeleteServer(id);
  }
}
