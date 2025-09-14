// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_chat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VoiceChat _$VoiceChatFromJson(Map<String, dynamic> json) => _VoiceChat(
  id: (json['id'] as num).toInt(),
  voiceChannelId: (json['voiceChannelId'] as num).toInt(),
  userId: (json['userId'] as num).toInt(),
  text: json['text'] as String,
  replayToMessageId: (json['replayToMessageId'] as num?)?.toInt(),
  joinedAt: DateTime.parse(json['joinedAt'] as String),
  leftAt: json['leftAt'] == null
      ? null
      : DateTime.parse(json['leftAt'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$VoiceChatToJson(_VoiceChat instance) =>
    <String, dynamic>{
      'id': instance.id,
      'voiceChannelId': instance.voiceChannelId,
      'userId': instance.userId,
      'text': instance.text,
      'replayToMessageId': instance.replayToMessageId,
      'joinedAt': instance.joinedAt.toIso8601String(),
      'leftAt': instance.leftAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
    };
