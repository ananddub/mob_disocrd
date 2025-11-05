import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class ChannelMemberService {
  static final _instance = ChannelMemberService._internal();
  factory ChannelMemberService() => _instance;
  ChannelMemberService._internal();

  Future<ChannelMemberData> createChannelMember(
    int channelId,
    int userId,
    String role,
    int joinedAt, {
    bool isSilent = false,
  }) async {
    final mydb = isSilent ? silentDb : db;
    final result = await mydb.createChannelMember(channelId, userId, role, joinedAt);
    return result.first;
  }

  Stream<List<ChannelMemberData>> getAllChannelMembers() {
    return db.getChannelMembersAll().watch();
  }

  Stream<ChannelMemberData?> getChannelMemberById(int id) {
    return db.getChannelMembersById(id).watchSingleOrNull();
  }

  Future<bool> updateChannelMemberRole(
    int id,
    String role, {
    bool isSilent = false,
  }) async {
    final mydb = isSilent ? silentDb : db;
    return await mydb.updateChannelMemberRole(role, id) > 0;
  }

  Future<int> deleteChannelMember(int id, {bool isSilent = false}) async {
    final mydb = isSilent ? silentDb : db;
    return await mydb.deleteChannelMemberById(id);
  }

  Future<int> deleteAllChannelMembers({bool isSilent = false}) async {
    final mydb = isSilent ? silentDb : db;
    return await mydb.deleteChannelMemberAll();
  }
}
