// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
  id: (json['id'] as num).toInt(),
  username: json['username'] as String,
  email: json['email'] as String,
  full_name: json['full_name'] as String?,
  profile_pic: json['profile_pic'] as String?,
  is_main: (json['is_main'] as num?)?.toInt() ?? 0,
  color_code: json['color_code'] as String?,
  background_color: json['background_color'] as String?,
  background_pic: json['background_pic'] as String?,
  bio: json['bio'] as String?,
  created_at: DateTime.parse(json['created_at'] as String),
  updated_at: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'email': instance.email,
  'full_name': instance.full_name,
  'profile_pic': instance.profile_pic,
  'is_main': instance.is_main,
  'color_code': instance.color_code,
  'background_color': instance.background_color,
  'background_pic': instance.background_pic,
  'bio': instance.bio,
  'created_at': instance.created_at.toIso8601String(),
  'updated_at': instance.updated_at.toIso8601String(),
};
