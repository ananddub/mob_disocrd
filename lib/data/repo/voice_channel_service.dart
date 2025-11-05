import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class VoiceChannelService {
  static final _instance = VoiceChannelService._internal();
  factory VoiceChannelService() => _instance;
  VoiceChannelService._internal();

  Future<VoiceChannelData> createVoiceChannel(
    int channelId,
    bool isActive,
    double? startedAt,
    double? endedAt,
  ) async {
    final result = await db.createVoiceChannel(channelId, isActive, startedAt, endedAt);
    return result.first;
  }

  Stream<List<VoiceChannelData>> getAllVoiceChannels() {
    return db.getAllVoiceChannels().watch();
  }

  Stream<VoiceChannelData?> getVoiceChannelById(int id) {
    return db.getVoiceChannelById(id).watchSingleOrNull();
  }

  Future<bool> updateVoiceChannel(
    bool isActive,
    double? startedAt,
    double? endedAt,
    int id,
  ) async {
    return await db.updateVoiceChannel(isActive, startedAt, endedAt, id) > 0;
  }

  Future<int> deleteVoiceChannel(int id) async {
    return await db.deleteVoiceChannel(id);
  }
}
