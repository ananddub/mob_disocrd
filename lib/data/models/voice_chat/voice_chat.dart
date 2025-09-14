import 'package:freezed_annotation/freezed_annotation.dart';

part 'voice_chat.freezed.dart';
part 'voice_chat.g.dart';

@freezed
sealed class VoiceChat with _$VoiceChat {
  const factory VoiceChat({
    required int id,
    required int voiceChannelId,
    required int userId,
    required String text,
    int? replayToMessageId,
    required DateTime joinedAt,
    DateTime? leftAt,
    required DateTime createdAt,
  }) = _VoiceChat;

  factory VoiceChat.fromJson(Map<String, dynamic> json) =>
      _$VoiceChatFromJson(json);
}
