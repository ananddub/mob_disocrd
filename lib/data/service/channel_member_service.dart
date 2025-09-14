import 'package:mob_disocrd/data/models/channel_member/channel_member.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class ChannelMemberService {
  static final _instance = ChannelMemberService._internal();
  factory ChannelMemberService() => _instance;
  ChannelMemberService._internal();

  Future<int?> createChannelMember(ChannelMember channelMember) async {
    return await Tables.channelMember.create(channelMember.toJson());
  }

  Future<List<ChannelMember>> getAllChannelMembers() async {
    final result = await Tables.channelMember.getAll();
    return result?.map((json) => ChannelMember.fromJson(json)).toList() ?? [];
  }

  Future<ChannelMember?> getChannelMemberById(int id) async {
    final result = await Tables.channelMember.getById(id);
    return result != null ? ChannelMember.fromJson(result) : null;
  }

  Future<int?> updateChannelMember(int id, ChannelMember channelMember) async {
    return await Tables.channelMember.update(id, channelMember.toJson());
  }

  Future<int?> deleteChannelMember(int id) async {
    return await Tables.channelMember.delete(id);
  }
}
