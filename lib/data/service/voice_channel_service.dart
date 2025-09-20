import 'package:mob_disocrd/data/models/voice_channel/voice_channel.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class VoiceChannelService {
  static final _instance = VoiceChannelService._internal();
  factory VoiceChannelService() => _instance;
  VoiceChannelService._internal();

  Future<int?> createVoiceChannel(VoiceChannel voiceChannel) async {
    return await Tables.voiceChannel.create(voiceChannel.toJson());
  }

  Stream<List<VoiceChannel>> getAllVoiceChannels() async* {
    await for (final result in Tables.voiceChannel.getAll()) {
    yield result.map((json) => VoiceChannel.fromJson(json)).toList(); }
  }

  Stream<VoiceChannel?> getVoiceChannelById(int id) async* {
    await for (final result in Tables.voiceChannel.getById(id)) {
    yield result != null ? VoiceChannel.fromJson(result) : null; }
  }

  Future<int?> updateVoiceChannel(int id, VoiceChannel voiceChannel) async {
    return await Tables.voiceChannel.update(id, voiceChannel.toJson());
  }

  Future<int?> deleteVoiceChannel(int id) async {
    return await Tables.voiceChannel.delete(id);
  }
}
