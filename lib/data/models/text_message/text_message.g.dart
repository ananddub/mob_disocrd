// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TextMessage _$TextMessageFromJson(Map<String, dynamic> json) => _TextMessage(
  id: (json['id'] as num).toInt(),
  textChannelId: (json['textChannelId'] as num).toInt(),
  senderId: (json['senderId'] as num).toInt(),
  replyToMessageId: (json['replyToMessageId'] as num?)?.toInt(),
  content: json['content'] as String,
  sentAt: DateTime.parse(json['sentAt'] as String),
  isEdited: json['isEdited'] as bool? ?? false,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$TextMessageToJson(_TextMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'textChannelId': instance.textChannelId,
      'senderId': instance.senderId,
      'replyToMessageId': instance.replyToMessageId,
      'content': instance.content,
      'sentAt': instance.sentAt.toIso8601String(),
      'isEdited': instance.isEdited,
      'createdAt': instance.createdAt.toIso8601String(),
    };
