// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Channel _$ChannelFromJson(Map<String, dynamic> json) => _Channel(
  id: (json['id'] as num).toInt(),
  unique_id: json['unique_id'] as String,
  name: json['name'] as String,
  pic: json['pic'] as String?,
  description: json['description'] as String?,
  position: (json['position'] as num).toInt(),
  group_id: (json['group_id'] as num?)?.toInt(),
  created_at: DateTime.parse(json['created_at'] as String),
  updated_at: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$ChannelToJson(_Channel instance) => <String, dynamic>{
  'id': instance.id,
  'unique_id': instance.unique_id,
  'name': instance.name,
  'pic': instance.pic,
  'description': instance.description,
  'position': instance.position,
  'group_id': instance.group_id,
  'created_at': instance.created_at.toIso8601String(),
  'updated_at': instance.updated_at.toIso8601String(),
};
