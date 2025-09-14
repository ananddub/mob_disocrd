// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voice_chat.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VoiceChat {

 int get id; int get voiceChannelId; int get userId; String get text; int? get replayToMessageId; DateTime get joinedAt; DateTime? get leftAt; DateTime get createdAt;
/// Create a copy of VoiceChat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoiceChatCopyWith<VoiceChat> get copyWith => _$VoiceChatCopyWithImpl<VoiceChat>(this as VoiceChat, _$identity);

  /// Serializes this VoiceChat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoiceChat&&(identical(other.id, id) || other.id == id)&&(identical(other.voiceChannelId, voiceChannelId) || other.voiceChannelId == voiceChannelId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.text, text) || other.text == text)&&(identical(other.replayToMessageId, replayToMessageId) || other.replayToMessageId == replayToMessageId)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.leftAt, leftAt) || other.leftAt == leftAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,voiceChannelId,userId,text,replayToMessageId,joinedAt,leftAt,createdAt);

@override
String toString() {
  return 'VoiceChat(id: $id, voiceChannelId: $voiceChannelId, userId: $userId, text: $text, replayToMessageId: $replayToMessageId, joinedAt: $joinedAt, leftAt: $leftAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $VoiceChatCopyWith<$Res>  {
  factory $VoiceChatCopyWith(VoiceChat value, $Res Function(VoiceChat) _then) = _$VoiceChatCopyWithImpl;
@useResult
$Res call({
 int id, int voiceChannelId, int userId, String text, int? replayToMessageId, DateTime joinedAt, DateTime? leftAt, DateTime createdAt
});




}
/// @nodoc
class _$VoiceChatCopyWithImpl<$Res>
    implements $VoiceChatCopyWith<$Res> {
  _$VoiceChatCopyWithImpl(this._self, this._then);

  final VoiceChat _self;
  final $Res Function(VoiceChat) _then;

/// Create a copy of VoiceChat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? voiceChannelId = null,Object? userId = null,Object? text = null,Object? replayToMessageId = freezed,Object? joinedAt = null,Object? leftAt = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,voiceChannelId: null == voiceChannelId ? _self.voiceChannelId : voiceChannelId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,replayToMessageId: freezed == replayToMessageId ? _self.replayToMessageId : replayToMessageId // ignore: cast_nullable_to_non_nullable
as int?,joinedAt: null == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime,leftAt: freezed == leftAt ? _self.leftAt : leftAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [VoiceChat].
extension VoiceChatPatterns on VoiceChat {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoiceChat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoiceChat() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoiceChat value)  $default,){
final _that = this;
switch (_that) {
case _VoiceChat():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoiceChat value)?  $default,){
final _that = this;
switch (_that) {
case _VoiceChat() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int voiceChannelId,  int userId,  String text,  int? replayToMessageId,  DateTime joinedAt,  DateTime? leftAt,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoiceChat() when $default != null:
return $default(_that.id,_that.voiceChannelId,_that.userId,_that.text,_that.replayToMessageId,_that.joinedAt,_that.leftAt,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int voiceChannelId,  int userId,  String text,  int? replayToMessageId,  DateTime joinedAt,  DateTime? leftAt,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _VoiceChat():
return $default(_that.id,_that.voiceChannelId,_that.userId,_that.text,_that.replayToMessageId,_that.joinedAt,_that.leftAt,_that.createdAt);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int voiceChannelId,  int userId,  String text,  int? replayToMessageId,  DateTime joinedAt,  DateTime? leftAt,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _VoiceChat() when $default != null:
return $default(_that.id,_that.voiceChannelId,_that.userId,_that.text,_that.replayToMessageId,_that.joinedAt,_that.leftAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VoiceChat implements VoiceChat {
  const _VoiceChat({required this.id, required this.voiceChannelId, required this.userId, required this.text, this.replayToMessageId, required this.joinedAt, this.leftAt, required this.createdAt});
  factory _VoiceChat.fromJson(Map<String, dynamic> json) => _$VoiceChatFromJson(json);

@override final  int id;
@override final  int voiceChannelId;
@override final  int userId;
@override final  String text;
@override final  int? replayToMessageId;
@override final  DateTime joinedAt;
@override final  DateTime? leftAt;
@override final  DateTime createdAt;

/// Create a copy of VoiceChat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoiceChatCopyWith<_VoiceChat> get copyWith => __$VoiceChatCopyWithImpl<_VoiceChat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VoiceChatToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoiceChat&&(identical(other.id, id) || other.id == id)&&(identical(other.voiceChannelId, voiceChannelId) || other.voiceChannelId == voiceChannelId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.text, text) || other.text == text)&&(identical(other.replayToMessageId, replayToMessageId) || other.replayToMessageId == replayToMessageId)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.leftAt, leftAt) || other.leftAt == leftAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,voiceChannelId,userId,text,replayToMessageId,joinedAt,leftAt,createdAt);

@override
String toString() {
  return 'VoiceChat(id: $id, voiceChannelId: $voiceChannelId, userId: $userId, text: $text, replayToMessageId: $replayToMessageId, joinedAt: $joinedAt, leftAt: $leftAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$VoiceChatCopyWith<$Res> implements $VoiceChatCopyWith<$Res> {
  factory _$VoiceChatCopyWith(_VoiceChat value, $Res Function(_VoiceChat) _then) = __$VoiceChatCopyWithImpl;
@override @useResult
$Res call({
 int id, int voiceChannelId, int userId, String text, int? replayToMessageId, DateTime joinedAt, DateTime? leftAt, DateTime createdAt
});




}
/// @nodoc
class __$VoiceChatCopyWithImpl<$Res>
    implements _$VoiceChatCopyWith<$Res> {
  __$VoiceChatCopyWithImpl(this._self, this._then);

  final _VoiceChat _self;
  final $Res Function(_VoiceChat) _then;

/// Create a copy of VoiceChat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? voiceChannelId = null,Object? userId = null,Object? text = null,Object? replayToMessageId = freezed,Object? joinedAt = null,Object? leftAt = freezed,Object? createdAt = null,}) {
  return _then(_VoiceChat(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,voiceChannelId: null == voiceChannelId ? _self.voiceChannelId : voiceChannelId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,replayToMessageId: freezed == replayToMessageId ? _self.replayToMessageId : replayToMessageId // ignore: cast_nullable_to_non_nullable
as int?,joinedAt: null == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime,leftAt: freezed == leftAt ? _self.leftAt : leftAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
