import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class ChannelService {
  static final _instance = ChannelService._internal();
  factory ChannelService() => _instance;
  ChannelService._internal();

  Future<void> createChannel({
    int? serverId,
    int? categoryId,
    required String uniqueId,
    required String name,
    required String type,
    String? pic,
    int position = 0,
    String? topic,
    String? description,
    bool isNsfw = false,
    int slowmodeDelay = 0,
    int userLimit = 0,
    int bitrate = 64000,
    bool isPrivate = false,
  }) async {
    await db.transaction(() async {
      await db.createChannel(
        serverId,
        categoryId,
        uniqueId,
        name,
        type,
        pic,
        position,
        topic,
        description,
        isNsfw,
        slowmodeDelay,
        userLimit,
        bitrate,
        isPrivate,
      );
      final data = await db.getAllChannels().get();
      for (var i = 0; i < data.length; i++) {
        final channel = data[i];
        await db.updateChannelPosition(i, channel.uniqueId);
      }
    });
  }

  Selectable<ChannelData> getAllChannels() {
    return db.getAllChannels();
  }

  Selectable<ChannelData?> getChannelById(int id) {
    return db.getChannelById(id);
  }

  Selectable<ChannelData?> getChannelByUniqueId(String uniqueId) {
    return db.getChannelByUniqueId(uniqueId);
  }

  Future<bool> updateChannel(
    String uniqueId,
    String name,
    String type,
    String? pic,
    int position,
    String? topic,
    String? description,
    int? groupId,
    bool isNsfw,
    int slowmodeDelay,
  ) async {
    return await db.updateChannel(
          name,
          type,
          pic,
          position,
          topic,
          description,
          groupId,
          isNsfw,
          slowmodeDelay,
          uniqueId,
        ) >
        0;
  }

  Future<int> deleteChannelByUniqueId(String uniqueId) async {
    return await db.deleteChannelByUniqueid(uniqueId);
  }

  Future<int> deleteChannel(int id) async {
    return await db.deleteChannelById(id);
  }

  Future<void> updateChannelPosition(List<ChannelData?> data) async {
    for (var i = 0; i < data.length; i++) {
      final channel = data[i];
      await db.updateChannelPosition(i, channel!.uniqueId);
    }
  }
}
