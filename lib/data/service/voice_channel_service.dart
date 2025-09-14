import 'package:mob_disocrd/data/models/voice_channel/voice_channel.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class VoiceChannelService {
  static final _instance = VoiceChannelService._internal();
  factory VoiceChannelService() => _instance;
  VoiceChannelService._internal();

  Future<int?> createVoiceChannel(VoiceChannel voiceChannel) async {
    return await Tables.voiceChannel.create(voiceChannel.toJson());
  }

  Future<List<VoiceChannel>> getAllVoiceChannels() async {
    final result = await Tables.voiceChannel.getAll();
    return result?.map((json) => VoiceChannel.fromJson(json)).toList() ?? [];
  }

  Future<VoiceChannel?> getVoiceChannelById(int id) async {
    final result = await Tables.voiceChannel.getById(id);
    return result != null ? VoiceChannel.fromJson(result) : null;
  }

  Future<int?> updateVoiceChannel(int id, VoiceChannel voiceChannel) async {
    return await Tables.voiceChannel.update(id, voiceChannel.toJson());
  }

  Future<int?> deleteVoiceChannel(int id) async {
    return await Tables.voiceChannel.delete(id);
  }
}
