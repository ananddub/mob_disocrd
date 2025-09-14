import 'package:mob_disocrd/data/models/role/role.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class RoleService {
  static final _instance = RoleService._internal();
  factory RoleService() => _instance;
  RoleService._internal();

  Future<int?> createRole(Role role) async {
    return await Tables.role.create(role.toJson());
  }

  Future<List<Role>> getAllRoles() async {
    final result = await Tables.role.getAll();
    return result?.map((json) => Role.fromJson(json)).toList() ?? [];
  }

  Future<Role?> getRoleById(int id) async {
    final result = await Tables.role.getById(id);
    return result != null ? Role.fromJson(result) : null;
  }

  Future<int?> updateRole(int id, Role role) async {
    return await Tables.role.update(id, role.toJson());
  }

  Future<int?> deleteRole(int id) async {
    return await Tables.role.delete(id);
  }
}
