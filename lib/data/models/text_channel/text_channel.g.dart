// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_channel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TextChannel _$TextChannelFromJson(Map<String, dynamic> json) => _TextChannel(
  id: (json['id'] as num).toInt(),
  channelId: (json['channelId'] as num).toInt(),
  topic: json['topic'] as String?,
  isArchived: json['isArchived'] as bool? ?? false,
  archivedAt: json['archivedAt'] == null
      ? null
      : DateTime.parse(json['archivedAt'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$TextChannelToJson(_TextChannel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'channelId': instance.channelId,
      'topic': instance.topic,
      'isArchived': instance.isArchived,
      'archivedAt': instance.archivedAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
    };
