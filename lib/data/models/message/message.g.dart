// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessageModel _$MessageModelFromJson(Map<String, dynamic> json) =>
    _MessageModel(
      id: (json['id'] as num).toInt(),
      user_id: (json['user_id'] as num).toInt(),
      sender_id: (json['sender_id'] as num).toInt(),
      reply_to_message_id: (json['reply_to_message_id'] as num?)?.toInt(),
      content: json['content'] as String,
      isRead: (json['isRead'] as num?)?.toInt() ?? 0,
      created_at: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$MessageModelToJson(_MessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'sender_id': instance.sender_id,
      'reply_to_message_id': instance.reply_to_message_id,
      'content': instance.content,
      'isRead': instance.isRead,
      'created_at': instance.created_at.toIso8601String(),
    };
