// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TextMessage {

 int get id; int get textChannelId; int get senderId; int? get replyToMessageId; String get content; DateTime get sentAt; bool get isEdited; DateTime get createdAt;
/// Create a copy of TextMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TextMessageCopyWith<TextMessage> get copyWith => _$TextMessageCopyWithImpl<TextMessage>(this as TextMessage, _$identity);

  /// Serializes this TextMessage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TextMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.textChannelId, textChannelId) || other.textChannelId == textChannelId)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.replyToMessageId, replyToMessageId) || other.replyToMessageId == replyToMessageId)&&(identical(other.content, content) || other.content == content)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt)&&(identical(other.isEdited, isEdited) || other.isEdited == isEdited)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,textChannelId,senderId,replyToMessageId,content,sentAt,isEdited,createdAt);

@override
String toString() {
  return 'TextMessage(id: $id, textChannelId: $textChannelId, senderId: $senderId, replyToMessageId: $replyToMessageId, content: $content, sentAt: $sentAt, isEdited: $isEdited, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $TextMessageCopyWith<$Res>  {
  factory $TextMessageCopyWith(TextMessage value, $Res Function(TextMessage) _then) = _$TextMessageCopyWithImpl;
@useResult
$Res call({
 int id, int textChannelId, int senderId, int? replyToMessageId, String content, DateTime sentAt, bool isEdited, DateTime createdAt
});




}
/// @nodoc
class _$TextMessageCopyWithImpl<$Res>
    implements $TextMessageCopyWith<$Res> {
  _$TextMessageCopyWithImpl(this._self, this._then);

  final TextMessage _self;
  final $Res Function(TextMessage) _then;

/// Create a copy of TextMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? textChannelId = null,Object? senderId = null,Object? replyToMessageId = freezed,Object? content = null,Object? sentAt = null,Object? isEdited = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,textChannelId: null == textChannelId ? _self.textChannelId : textChannelId // ignore: cast_nullable_to_non_nullable
as int,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as int,replyToMessageId: freezed == replyToMessageId ? _self.replyToMessageId : replyToMessageId // ignore: cast_nullable_to_non_nullable
as int?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,sentAt: null == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as DateTime,isEdited: null == isEdited ? _self.isEdited : isEdited // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [TextMessage].
extension TextMessagePatterns on TextMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TextMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TextMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TextMessage value)  $default,){
final _that = this;
switch (_that) {
case _TextMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TextMessage value)?  $default,){
final _that = this;
switch (_that) {
case _TextMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int textChannelId,  int senderId,  int? replyToMessageId,  String content,  DateTime sentAt,  bool isEdited,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TextMessage() when $default != null:
return $default(_that.id,_that.textChannelId,_that.senderId,_that.replyToMessageId,_that.content,_that.sentAt,_that.isEdited,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int textChannelId,  int senderId,  int? replyToMessageId,  String content,  DateTime sentAt,  bool isEdited,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _TextMessage():
return $default(_that.id,_that.textChannelId,_that.senderId,_that.replyToMessageId,_that.content,_that.sentAt,_that.isEdited,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int textChannelId,  int senderId,  int? replyToMessageId,  String content,  DateTime sentAt,  bool isEdited,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _TextMessage() when $default != null:
return $default(_that.id,_that.textChannelId,_that.senderId,_that.replyToMessageId,_that.content,_that.sentAt,_that.isEdited,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TextMessage implements TextMessage {
  const _TextMessage({required this.id, required this.textChannelId, required this.senderId, this.replyToMessageId, required this.content, required this.sentAt, this.isEdited = false, required this.createdAt});
  factory _TextMessage.fromJson(Map<String, dynamic> json) => _$TextMessageFromJson(json);

@override final  int id;
@override final  int textChannelId;
@override final  int senderId;
@override final  int? replyToMessageId;
@override final  String content;
@override final  DateTime sentAt;
@override@JsonKey() final  bool isEdited;
@override final  DateTime createdAt;

/// Create a copy of TextMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TextMessageCopyWith<_TextMessage> get copyWith => __$TextMessageCopyWithImpl<_TextMessage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TextMessageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TextMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.textChannelId, textChannelId) || other.textChannelId == textChannelId)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.replyToMessageId, replyToMessageId) || other.replyToMessageId == replyToMessageId)&&(identical(other.content, content) || other.content == content)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt)&&(identical(other.isEdited, isEdited) || other.isEdited == isEdited)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,textChannelId,senderId,replyToMessageId,content,sentAt,isEdited,createdAt);

@override
String toString() {
  return 'TextMessage(id: $id, textChannelId: $textChannelId, senderId: $senderId, replyToMessageId: $replyToMessageId, content: $content, sentAt: $sentAt, isEdited: $isEdited, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$TextMessageCopyWith<$Res> implements $TextMessageCopyWith<$Res> {
  factory _$TextMessageCopyWith(_TextMessage value, $Res Function(_TextMessage) _then) = __$TextMessageCopyWithImpl;
@override @useResult
$Res call({
 int id, int textChannelId, int senderId, int? replyToMessageId, String content, DateTime sentAt, bool isEdited, DateTime createdAt
});




}
/// @nodoc
class __$TextMessageCopyWithImpl<$Res>
    implements _$TextMessageCopyWith<$Res> {
  __$TextMessageCopyWithImpl(this._self, this._then);

  final _TextMessage _self;
  final $Res Function(_TextMessage) _then;

/// Create a copy of TextMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? textChannelId = null,Object? senderId = null,Object? replyToMessageId = freezed,Object? content = null,Object? sentAt = null,Object? isEdited = null,Object? createdAt = null,}) {
  return _then(_TextMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,textChannelId: null == textChannelId ? _self.textChannelId : textChannelId // ignore: cast_nullable_to_non_nullable
as int,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as int,replyToMessageId: freezed == replyToMessageId ? _self.replyToMessageId : replyToMessageId // ignore: cast_nullable_to_non_nullable
as int?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,sentAt: null == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as DateTime,isEdited: null == isEdited ? _self.isEdited : isEdited // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
