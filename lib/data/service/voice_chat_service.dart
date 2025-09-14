import 'package:mob_disocrd/data/models/voice_chat/voice_chat.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class VoiceChatService {
  static final _instance = VoiceChatService._internal();
  factory VoiceChatService() => _instance;
  VoiceChatService._internal();

  Future<int?> createVoiceChat(VoiceChat voiceChat) async {
    return await Tables.voiceChat.create(voiceChat.toJson());
  }

  Future<List<VoiceChat>> getAllVoiceChats() async {
    final result = await Tables.voiceChat.getAll();
    return result?.map((json) => VoiceChat.fromJson(json)).toList() ?? [];
  }

  Future<VoiceChat?> getVoiceChatById(int id) async {
    final result = await Tables.voiceChat.getById(id);
    return result != null ? VoiceChat.fromJson(result) : null;
  }

  Future<int?> updateVoiceChat(int id, VoiceChat voiceChat) async {
    return await Tables.voiceChat.update(id, voiceChat.toJson());
  }

  Future<int?> deleteVoiceChat(int id) async {
    return await Tables.voiceChat.delete(id);
  }
}
