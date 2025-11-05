import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class ChannelPermissionService {
  static final _instance = ChannelPermissionService._internal();
  factory ChannelPermissionService() => _instance;
  ChannelPermissionService._internal();

  Future<ChannelPermissionData> createChannelPermission({
    required int channelId,
    int? roleId,
    int? userId,
    int allowPermissions = 0,
    int denyPermissions = 0,
  }) async {
    final result = await db.createChannelPermission(
      channelId,
      roleId,
      userId,
      allowPermissions,
      denyPermissions,
    );
    return result.first;
  }

  Selectable<ChannelPermissionData> getAllChannelPermissions() {
    return db.getAllChannelPermissions();
  }

  Selectable<ChannelPermissionData> getChannelPermissionsByChannelId(
    int channelId,
  ) {
    return db.getChannelPermissionsByChannelId(channelId);
  }

  Selectable<ChannelPermissionData> getChannelPermissionsByRoleId(int roleId) {
    return db.getChannelPermissionsByRoleId(roleId);
  }

  Selectable<ChannelPermissionData> getChannelPermissionsByUserId(int userId) {
    return db.getChannelPermissionsByUserId(userId);
  }

  Future<int> updateChannelPermission({
    required int id,
    required int allowPermissions,
    required int denyPermissions,
  }) async {
    return await db.updateChannelPermission(
      allowPermissions,
      denyPermissions,
      id,
    );
  }

  Future<int> deleteChannelPermission(int id) async {
    return await db.deleteChannelPermission(id);
  }
}
