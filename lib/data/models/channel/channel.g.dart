// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Channel _$ChannelFromJson(Map<String, dynamic> json) => _Channel(
  id: (json['id'] as num).toInt(),
  uniqueId: json['uniqueId'] as String,
  name: json['name'] as String,
  pic: json['pic'] as String?,
  description: json['description'] as String?,
  isGroup: json['isGroup'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ChannelToJson(_Channel instance) => <String, dynamic>{
  'id': instance.id,
  'uniqueId': instance.uniqueId,
  'name': instance.name,
  'pic': instance.pic,
  'description': instance.description,
  'isGroup': instance.isGroup,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
