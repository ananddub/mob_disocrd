import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class ChannelService {
  static final _instance = ChannelService._internal();
  factory ChannelService() => _instance;
  ChannelService._internal();

  Future<void> createChannel(String uniqueId, String name, String? pic) async {
    await db.transaction(() async {
      await db.createChannel(uniqueId, name, pic);
      final data = await db.getAllChannels().get();
      for (var i = 0; i < data.length; i++) {
        final channel = data[i];
        await db.updateChannelPosition(channel.position, channel.uniqueId);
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
    String? pic,
    int position,
    String? description,
    int? groupId,
  ) async {
    return await db.updateChannel(
          name,
          pic,
          position,
          description,
          groupId,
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
