// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friend.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Friend _$FriendFromJson(Map<String, dynamic> json) => _Friend(
  id: (json['id'] as num).toInt(),
  userId: (json['userId'] as num?)?.toInt(),
  friendId: (json['friendId'] as num).toInt(),
  isAccepted: json['isAccepted'] as bool? ?? false,
  isBlocked: json['isBlocked'] as bool? ?? false,
  isPending: json['isPending'] as bool? ?? true,
  isFavorite: json['isFavorite'] as bool? ?? false,
  isRejected: json['isRejected'] as bool? ?? false,
  status: json['status'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$FriendToJson(_Friend instance) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'friendId': instance.friendId,
  'isAccepted': instance.isAccepted,
  'isBlocked': instance.isBlocked,
  'isPending': instance.isPending,
  'isFavorite': instance.isFavorite,
  'isRejected': instance.isRejected,
  'status': instance.status,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
