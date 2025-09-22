import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class ChannelMemberService {
  static final _instance = ChannelMemberService._internal();
  factory ChannelMemberService() => _instance;
  ChannelMemberService._internal();

  Future<int> createChannelMember(
    int channelId,
    int userId,
    String role,
    double joinedAt,
  ) async {
    return await db.createChannelMember(channelId, userId, role, joinedAt);
  }

  Stream<List<ChannelMemberData>> getAllChannelMembers() {
    return db.getChannelMembersAll().watch();
  }

  Stream<ChannelMemberData?> getChannelMemberById(int id) {
    return db.getChannelMembersById(id).watchSingleOrNull();
  }

  Future<bool> updateChannelMemberRole(int id, String role) async {
    return await db.updateChannelMemberRole(role, id) > 0;
  }

  Future<int> deleteChannelMember(int id) async {
    return await db.deleteChannelMemberById(id);
  }

  Future<int> deleteAllChannelMembers() async {
    return await db.deleteChannelMemberAll();
  }
}
