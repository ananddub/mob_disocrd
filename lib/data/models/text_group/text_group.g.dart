// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_group.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TextGroup _$TextGroupFromJson(Map<String, dynamic> json) => _TextGroup(
  id: (json['id'] as num?)?.toInt(),
  channel_id: json['channel_id'] as String,
  topic: json['topic'] as String?,
  created_at: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$TextGroupToJson(_TextGroup instance) =>
    <String, dynamic>{
      'id': instance.id,
      'channel_id': instance.channel_id,
      'topic': instance.topic,
      'created_at': instance.created_at.toIso8601String(),
    };
