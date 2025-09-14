// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Message _$MessageFromJson(Map<String, dynamic> json) => _Message(
  id: (json['id'] as num).toInt(),
  userId: (json['userId'] as num).toInt(),
  senderId: (json['senderId'] as num).toInt(),
  replyToMessageId: (json['replyToMessageId'] as num?)?.toInt(),
  content: json['content'] as String,
  isRead: json['isRead'] as bool? ?? false,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$MessageToJson(_Message instance) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'senderId': instance.senderId,
  'replyToMessageId': instance.replyToMessageId,
  'content': instance.content,
  'isRead': instance.isRead,
  'createdAt': instance.createdAt.toIso8601String(),
};
