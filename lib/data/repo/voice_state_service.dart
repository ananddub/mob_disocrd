import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class VoiceStateService {
  static final _instance = VoiceStateService._internal();
  factory VoiceStateService() => _instance;
  VoiceStateService._internal();

  Future<VoiceStateData> createVoiceState({
    required int userId,
    required int channelId,
    int? serverId,
    required String sessionId,
    bool isMuted = false,
    bool isDeafened = false,
    bool selfMute = false,
    bool selfDeaf = false,
    bool selfVideo = false,
    bool selfStream = false,
    bool suppress = false,
  }) async {
    final result = await db.createVoiceState(
      userId,
      channelId,
      serverId,
      sessionId,
      isMuted,
      isDeafened,
      selfMute,
      selfDeaf,
      selfVideo,
      selfStream,
      suppress,
    );
    return result.first;
  }

  Selectable<VoiceStateData> getAllVoiceStates() {
    return db.getAllVoiceStates();
  }

  Selectable<VoiceStateData> getVoiceStatesByUserId(int userId) {
    return db.getVoiceStatesByUserId(userId);
  }

  Selectable<VoiceStateData> getVoiceStatesByChannelId(int channelId) {
    return db.getVoiceStatesByChannelId(channelId);
  }

  Selectable<VoiceStateData?> getVoiceStateBySessionId(String sessionId) {
    return db.getVoiceStateBySessionId(sessionId);
  }

  Future<int> updateVoiceState({
    required int id,
    required bool isMuted,
    required bool isDeafened,
    required bool selfMute,
    required bool selfDeaf,
    required bool selfVideo,
    required bool selfStream,
    required bool suppress,
  }) async {
    return await db.updateVoiceState(
      isMuted,
      isDeafened,
      selfMute,
      selfDeaf,
      selfVideo,
      selfStream,
      suppress,
      id,
    );
  }

  Future<int> deleteVoiceState(int id) async {
    return await db.deleteVoiceState(id);
  }

  Future<int> deleteVoiceStateByUserAndChannel({
    required int userId,
    required int channelId,
  }) async {
    return await db.deleteVoiceStateByUserAndChannel(userId, channelId);
  }
}
