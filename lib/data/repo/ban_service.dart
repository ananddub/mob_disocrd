import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class BanService {
  static final _instance = BanService._internal();
  factory BanService() => _instance;
  BanService._internal();

  Future<BanData> createBan({
    required int serverId,
    required int userId,
    required int moderatorId,
    String? reason,
    int? expiresAt,
  }) async {
    final result = await db.createBan(serverId, userId, moderatorId, reason, expiresAt);
    return result.first;
  }

  Selectable<BanData> getAllBans() {
    return db.getAllBans();
  }

  Selectable<BanData> getBansByServerId(int serverId) {
    return db.getBansByServerId(serverId);
  }

  Selectable<BanData> getBansByUserId(int userId) {
    return db.getBansByUserId(userId);
  }

  Selectable<BanData?> getBanByServerAndUser({
    required int serverId,
    required int userId,
  }) {
    return db.getBanByServerAndUser(serverId, userId);
  }

  Future<int> deleteBan(int id) async {
    return await db.deleteBan(id);
  }

  Future<int> softDeleteBan(int id) async {
    return await db.softDeleteBan(id);
  }
}
