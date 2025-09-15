// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_channel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TextChannel _$TextChannelFromJson(Map<String, dynamic> json) => _TextChannel(
  id: (json['id'] as num?)?.toInt(),
  group_id: (json['group_id'] as num).toInt(),
  topic: json['topic'] as String?,
  isArchived: (json['isArchived'] as num?)?.toInt() ?? 0,
  archived_at: json['archived_at'] == null
      ? null
      : DateTime.parse(json['archived_at'] as String),
  created_at: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$TextChannelToJson(_TextChannel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'group_id': instance.group_id,
      'topic': instance.topic,
      'isArchived': instance.isArchived,
      'archived_at': instance.archived_at?.toIso8601String(),
      'created_at': instance.created_at.toIso8601String(),
    };
