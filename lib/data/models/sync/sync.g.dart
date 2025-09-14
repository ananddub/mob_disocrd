// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Sync _$SyncFromJson(Map<String, dynamic> json) => _Sync(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  lastSync: DateTime.parse(json['lastSync'] as String),
  isSyned: json['isSyned'] as bool,
  status: json['status'] as String,
);

Map<String, dynamic> _$SyncToJson(_Sync instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'lastSync': instance.lastSync.toIso8601String(),
  'isSyned': instance.isSyned,
  'status': instance.status,
};
