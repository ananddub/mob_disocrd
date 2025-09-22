import 'package:mob_disocrd/data/models/channel/channel.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class ChannelService {
  static final _instance = ChannelService._internal();
  factory ChannelService() => _instance;
  ChannelService._internal();

  Future<int?> createChannel({
    required String name,
    required String uniqueId,
    required int position,
  }) async {
    return await Tables.channel.create({
      'name': name,
      'unique_id': uniqueId,
      'position': position,
    });
  }

  Stream<List<Channel>> getAllChannels() async* {
    await for (final result in Tables.channel.getAll()) {
      yield result.map((json) => Channel.fromJson(json)).toList();
    }
  }

  Stream<Channel?> getChannelById(int id) async* {
    await for (final result in Tables.channel.getById(id)) {
      yield result != null ? Channel.fromJson(result) : null;
    }
  }

  Future<int?> updateChannel(int id, Channel channel) async {
    return await Tables.channel.update(id, channel.toJson());
  }

  Future<int?> deleteChannel(int id) async {
    return await Tables.channel.delete(id);
  }

  Future<void> updateChannelPosition(List<Channel> data) async {
    await Tables.channel.updatePositions(data);
  }
}
