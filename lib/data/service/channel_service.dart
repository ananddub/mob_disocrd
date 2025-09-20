import 'dart:ffi';

import 'package:mob_disocrd/data/models/channel/channel.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class ChannelService {
  static final _instance = ChannelService._internal();
  factory ChannelService() => _instance;
  ChannelService._internal();

  Future<int?> createChannel(Channel channel) async {
    return await Tables.channel.create(channel.toJson());
  }

  Future<List<Channel>> getAllChannels() async {
    final result = await Tables.channel.getAll();
    return result?.map((json) => Channel.fromJson(json)).toList() ?? [];
  }

  Future<Channel?> getChannelById(int id) async {
    final result = await Tables.channel.getById(id);
    return result != null ? Channel.fromJson(result) : null;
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
