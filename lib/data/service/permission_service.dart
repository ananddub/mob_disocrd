import 'package:mob_disocrd/data/models/permission/permission.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class PermissionService {
  static final _instance = PermissionService._internal();
  factory PermissionService() => _instance;
  PermissionService._internal();

  Future<int?> createPermission(Permission permission) async {
    return await Tables.permission.create(permission.toJson());
  }

  Stream<List<Permission>> getAllPermissions() async* {
    await for (final result in Tables.permission.getAll()) {
    yield result.map((json) => Permission.fromJson(json)).toList(); }
  }

  Stream<Permission?> getPermissionById(int id) async* {
    await for (final result in Tables.permission.getById(id)) {
    yield result != null ? Permission.fromJson(result) : null; }
  }

  Future<int?> updatePermission(int id, Permission permission) async {
    return await Tables.permission.update(id, permission.toJson());
  }

  Future<int?> deletePermission(int id) async {
    return await Tables.permission.delete(id);
  }
}
