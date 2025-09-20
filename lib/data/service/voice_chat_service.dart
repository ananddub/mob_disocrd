import 'package:mob_disocrd/data/models/voice_chat/voice_chat.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class VoiceChatService {
  static final _instance = VoiceChatService._internal();
  factory VoiceChatService() => _instance;
  VoiceChatService._internal();

  Future<int?> createVoiceChat(VoiceChat voiceChat) async {
    return await Tables.voiceChat.create(voiceChat.toJson());
  }

  Stream<List<VoiceChat>> getAllVoiceChats() async* {
    await for (final result in Tables.voiceChat.getAll()) {
    yield result.map((json) => VoiceChat.fromJson(json)).toList(); }
  }

  Stream<VoiceChat?> getVoiceChatById(int id) async* {
    await for (final result in Tables.voiceChat.getById(id)) {
    yield result != null ? VoiceChat.fromJson(result) : null; }
  }

  Future<int?> updateVoiceChat(int id, VoiceChat voiceChat) async {
    return await Tables.voiceChat.update(id, voiceChat.toJson());
  }

  Future<int?> deleteVoiceChat(int id) async {
    return await Tables.voiceChat.delete(id);
  }
}
