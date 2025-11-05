import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class MemberRoleService {
  static final _instance = MemberRoleService._internal();
  factory MemberRoleService() => _instance;
  MemberRoleService._internal();

  Future<MemberRoleData> createMemberRole({
    required int memberId,
    required int roleId,
  }) async {
    final result = await db.createMemberRole(memberId, roleId);
    return result.first;
  }

  Selectable<MemberRoleData> getAllMemberRoles() {
    return db.getAllMemberRoles();
  }

  Selectable<MemberRoleData> getMemberRolesByMemberId(int memberId) {
    return db.getMemberRolesByMemberId(memberId);
  }

  Selectable<MemberRoleData> getMemberRolesByRoleId(int roleId) {
    return db.getMemberRolesByRoleId(roleId);
  }

  Future<int> deleteMemberRole(int id) async {
    return await db.deleteMemberRole(id);
  }

  Future<int> deleteMemberRoleByMemberAndRole({
    required int memberId,
    required int roleId,
  }) async {
    return await db.deleteMemberRoleByMemberAndRole(memberId, roleId);
  }
}
