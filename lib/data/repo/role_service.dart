import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class RoleService {
  static final _instance = RoleService._internal();
  factory RoleService() => _instance;
  RoleService._internal();

  Future<int> createRole(int id ,String name, String? description) async {
    return await db.createRole(id,name, description);
  }

  Stream<List<RoleData>> getAllRoles() {
    return db.getAllRoles().watch();
  }

  Stream<RoleData?> getRoleById(int id) {
    return db.getRoleById(id).watchSingleOrNull();
  }

  Future<bool> updateRole(int id, String name, String? description) async {
    return await db.updateRole(name, description, id) > 0;
  }

  Future<int> deleteRole(int id) async {
    return await db.deleteRole(id);
  }
}
