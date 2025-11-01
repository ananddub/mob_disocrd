import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class AuditLogService {
  static final _instance = AuditLogService._internal();
  factory AuditLogService() => _instance;
  AuditLogService._internal();

  Future<int> createAuditLog({
    required int serverId,
    int? userId,
    required String actions,
    int? targetId,
    String? targetType,
    String? changess,
    String? reason,
  }) async {
    return await db.createAuditLog(
      serverId,
      userId,
      actions,
      targetId,
      targetType,
      changess,
      reason,
    );
  }

  Selectable<AuditLogData> getAllAuditLogs() {
    return db.getAllAuditLogs();
  }

  Selectable<AuditLogData> getAuditLogsByServerId(int serverId) {
    return db.getAuditLogsByServerId(serverId);
  }

  Selectable<AuditLogData> getAuditLogsByUserId(int userId) {
    return db.getAuditLogsByUserId(userId);
  }

  Selectable<AuditLogData> getAuditLogsByAction(String actions) {
    return db.getAuditLogsByAction(actions);
  }

  Selectable<AuditLogData> getAuditLogsByServerAndAction({
    required int serverId,
    required String actions,
  }) {
    return db.getAuditLogsByServerAndAction(serverId, actions);
  }

  Future<int> deleteAuditLog(int id) async {
    return await db.deleteAuditLog(id);
  }
}
