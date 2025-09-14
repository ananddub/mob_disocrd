import 'package:mob_disocrd/data/models/permission/permission.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class PermissionService {
  static final _instance = PermissionService._internal();
  factory PermissionService() => _instance;
  PermissionService._internal();

  Future<int?> createPermission(Permission permission) async {
    return await Tables.permission.create(permission.toJson());
  }

  Future<List<Permission>> getAllPermissions() async {
    final result = await Tables.permission.getAll();
    return result?.map((json) => Permission.fromJson(json)).toList() ?? [];
  }

  Future<Permission?> getPermissionById(int id) async {
    final result = await Tables.permission.getById(id);
    return result != null ? Permission.fromJson(result) : null;
  }

  Future<int?> updatePermission(int id, Permission permission) async {
    return await Tables.permission.update(id, permission.toJson());
  }

  Future<int?> deletePermission(int id) async {
    return await Tables.permission.delete(id);
  }
}
