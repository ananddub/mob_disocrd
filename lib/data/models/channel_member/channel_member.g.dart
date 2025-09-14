// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChannelMember _$ChannelMemberFromJson(Map<String, dynamic> json) =>
    _ChannelMember(
      id: (json['id'] as num).toInt(),
      channelId: (json['channelId'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      role: json['role'] as String,
      joinedAt: DateTime.parse(json['joinedAt'] as String),
    );

Map<String, dynamic> _$ChannelMemberToJson(_ChannelMember instance) =>
    <String, dynamic>{
      'id': instance.id,
      'channelId': instance.channelId,
      'userId': instance.userId,
      'role': instance.role,
      'joinedAt': instance.joinedAt.toIso8601String(),
    };
