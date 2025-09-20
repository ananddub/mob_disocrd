import 'package:mob_disocrd/data/models/role/role.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class RoleService {
  static final _instance = RoleService._internal();
  factory RoleService() => _instance;
  RoleService._internal();

  Future<int?> createRole(Role role) async {
    return await Tables.role.create(role.toJson());
  }

  Stream<List<Role>> getAllRoles() async* {
    await for (final result in Tables.role.getAll()) {
    yield result.map((json) => Role.fromJson(json)).toList(); }
  }

  Stream<Role?> getRoleById(int id) async* {
    await for (final result in Tables.role.getById(id)) {
    yield result != null ? Role.fromJson(result) : null; }
  }

  Future<int?> updateRole(int id, Role role) async {
    return await Tables.role.update(id, role.toJson());
  }

  Future<int?> deleteRole(int id) async {
    return await Tables.role.delete(id);
  }
}
