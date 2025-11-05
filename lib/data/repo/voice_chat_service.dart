import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class VoiceChatService {
  static final _instance = VoiceChatService._internal();
  factory VoiceChatService() => _instance;
  VoiceChatService._internal();

  Future<VoiceChatData> createVoiceChat(
    int voiceChannelId,
    int userId,
    String chat,
    int? replayToMessageId,
    int joinedAt,
    double? leftAt,
  ) async {
    final result = await db.createVoiceChat(
      voiceChannelId,
      userId,
      chat,
      replayToMessageId,
      joinedAt,
      leftAt,
    );
    return result.first;
  }

  Stream<List<VoiceChatData>> getAllVoiceChats() {
    return db.getAllVoiceChats().watch();
  }

  Stream<VoiceChatData?> getVoiceChatById(int id) {
    return db.getVoiceChatById(id).watchSingleOrNull();
  }

  Future<bool> updateVoiceChat(String chat, double? leftAt, int id) async {
    return await db.updateVoiceChat(chat, leftAt, id) > 0;
  }

  Future<int> deleteVoiceChat(int id) async {
    return await db.deleteVoiceChat(id);
  }
}
