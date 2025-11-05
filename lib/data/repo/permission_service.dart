import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class PermissionService {
  static final _instance = PermissionService._internal();
  factory PermissionService() => _instance;
  PermissionService._internal();

  Future<PermissionData> createPermission(String name, String? description) async {
    final result = await db.createPermission(name, description);
    return result.first;
  }

  Stream<List<PermissionData>> getAllPermissions() {
    return db.getAllPermissions().watch();
  }

  Stream<PermissionData?> getPermissionById(int id) {
    return db.getPermissionById(id).watchSingleOrNull();
  }

  Future<bool> updatePermission(
    int id,
    String name,
    String? description,
  ) async {
    return await db.updatePermission(name, description, id) > 0;
  }

  Future<int> deletePermission(int id) async {
    return await db.deletePermission(id);
  }
}
