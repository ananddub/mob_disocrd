// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_channel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VoiceChannel _$VoiceChannelFromJson(Map<String, dynamic> json) =>
    _VoiceChannel(
      id: (json['id'] as num).toInt(),
      channelId: (json['channelId'] as num).toInt(),
      isActive: json['isActive'] as bool? ?? false,
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      endedAt: json['endedAt'] == null
          ? null
          : DateTime.parse(json['endedAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$VoiceChannelToJson(_VoiceChannel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'channelId': instance.channelId,
      'isActive': instance.isActive,
      'startedAt': instance.startedAt?.toIso8601String(),
      'endedAt': instance.endedAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
    };
