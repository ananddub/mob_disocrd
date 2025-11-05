import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class RoleService {
  static final _instance = RoleService._internal();
  factory RoleService() => _instance;
  RoleService._internal();

  Future<RoleData> createRole({
    required int id,
    int? serverId,
    required String name,
    String? color,
    bool? hoist,
    int? position,
    int? permissions,
    bool? mentionable,
    String? icon,
    String? description,
    bool? isDefault,
  }) async {
    final result = await db.createRole(
      id,
      serverId,
      name,
      color,
      hoist,
      position,
      permissions,
      mentionable,
      icon,
      description,
      isDefault,
    );
    return result.first;
  }

  Stream<List<RoleData>> getAllRoles() {
    return db.getAllRoles().watch();
  }

  Stream<RoleData?> getRoleById(int id) {
    return db.getRoleById(id).watchSingleOrNull();
  }

  Future<bool> updateRole({
    required int id,
    required String name,
    String? color,
    bool? hoist,
    int? position,
    int? permissions,
    bool? mentionable,
    String? icon,
    String? description,
  }) async {
    return await db.updateRole(
          name,
          color,
          hoist,
          position,
          permissions,
          mentionable,
          icon,
          description,
          id,
        ) >
        0;
  }

  Future<int> deleteRole(int id) async {
    return await db.deleteRole(id);
  }
}
