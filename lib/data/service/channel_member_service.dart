import 'package:mob_disocrd/data/models/channel_member/channel_member.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class ChannelMemberService {
  static final _instance = ChannelMemberService._internal();
  factory ChannelMemberService() => _instance;
  ChannelMemberService._internal();

  Future<int?> createChannelMember(ChannelMember channelMember) async {
    return await Tables.channelMember.create(channelMember.toJson());
  }

  Stream<List<ChannelMember>> getAllChannelMembers() async* {
    await for (final result in Tables.channelMember.getAll()) {
    yield result.map((json) => ChannelMember.fromJson(json)).toList(); }
  }

  Stream<ChannelMember?> getChannelMemberById(int id) async* {
    await for (final result in Tables.channelMember.getById(id)) {
    yield result != null ? ChannelMember.fromJson(result) : null; }
  }

  Future<int?> updateChannelMember(int id, ChannelMember channelMember) async {
    return await Tables.channelMember.update(id, channelMember.toJson());
  }

  Future<int?> deleteChannelMember(int id) async {
    return await Tables.channelMember.delete(id);
  }
}
