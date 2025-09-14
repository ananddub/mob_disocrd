// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_channel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TextChannel {

 int get id; int get channelId; String? get topic; bool get isArchived; DateTime? get archivedAt; DateTime get createdAt;
/// Create a copy of TextChannel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TextChannelCopyWith<TextChannel> get copyWith => _$TextChannelCopyWithImpl<TextChannel>(this as TextChannel, _$identity);

  /// Serializes this TextChannel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TextChannel&&(identical(other.id, id) || other.id == id)&&(identical(other.channelId, channelId) || other.channelId == channelId)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.archivedAt, archivedAt) || other.archivedAt == archivedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,channelId,topic,isArchived,archivedAt,createdAt);

@override
String toString() {
  return 'TextChannel(id: $id, channelId: $channelId, topic: $topic, isArchived: $isArchived, archivedAt: $archivedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $TextChannelCopyWith<$Res>  {
  factory $TextChannelCopyWith(TextChannel value, $Res Function(TextChannel) _then) = _$TextChannelCopyWithImpl;
@useResult
$Res call({
 int id, int channelId, String? topic, bool isArchived, DateTime? archivedAt, DateTime createdAt
});




}
/// @nodoc
class _$TextChannelCopyWithImpl<$Res>
    implements $TextChannelCopyWith<$Res> {
  _$TextChannelCopyWithImpl(this._self, this._then);

  final TextChannel _self;
  final $Res Function(TextChannel) _then;

/// Create a copy of TextChannel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? channelId = null,Object? topic = freezed,Object? isArchived = null,Object? archivedAt = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as int,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,archivedAt: freezed == archivedAt ? _self.archivedAt : archivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [TextChannel].
extension TextChannelPatterns on TextChannel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TextChannel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TextChannel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TextChannel value)  $default,){
final _that = this;
switch (_that) {
case _TextChannel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TextChannel value)?  $default,){
final _that = this;
switch (_that) {
case _TextChannel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int channelId,  String? topic,  bool isArchived,  DateTime? archivedAt,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TextChannel() when $default != null:
return $default(_that.id,_that.channelId,_that.topic,_that.isArchived,_that.archivedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int channelId,  String? topic,  bool isArchived,  DateTime? archivedAt,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _TextChannel():
return $default(_that.id,_that.channelId,_that.topic,_that.isArchived,_that.archivedAt,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int channelId,  String? topic,  bool isArchived,  DateTime? archivedAt,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _TextChannel() when $default != null:
return $default(_that.id,_that.channelId,_that.topic,_that.isArchived,_that.archivedAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TextChannel implements TextChannel {
  const _TextChannel({required this.id, required this.channelId, this.topic, this.isArchived = false, this.archivedAt, required this.createdAt});
  factory _TextChannel.fromJson(Map<String, dynamic> json) => _$TextChannelFromJson(json);

@override final  int id;
@override final  int channelId;
@override final  String? topic;
@override@JsonKey() final  bool isArchived;
@override final  DateTime? archivedAt;
@override final  DateTime createdAt;

/// Create a copy of TextChannel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TextChannelCopyWith<_TextChannel> get copyWith => __$TextChannelCopyWithImpl<_TextChannel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TextChannelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TextChannel&&(identical(other.id, id) || other.id == id)&&(identical(other.channelId, channelId) || other.channelId == channelId)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.archivedAt, archivedAt) || other.archivedAt == archivedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,channelId,topic,isArchived,archivedAt,createdAt);

@override
String toString() {
  return 'TextChannel(id: $id, channelId: $channelId, topic: $topic, isArchived: $isArchived, archivedAt: $archivedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$TextChannelCopyWith<$Res> implements $TextChannelCopyWith<$Res> {
  factory _$TextChannelCopyWith(_TextChannel value, $Res Function(_TextChannel) _then) = __$TextChannelCopyWithImpl;
@override @useResult
$Res call({
 int id, int channelId, String? topic, bool isArchived, DateTime? archivedAt, DateTime createdAt
});




}
/// @nodoc
class __$TextChannelCopyWithImpl<$Res>
    implements _$TextChannelCopyWith<$Res> {
  __$TextChannelCopyWithImpl(this._self, this._then);

  final _TextChannel _self;
  final $Res Function(_TextChannel) _then;

/// Create a copy of TextChannel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? channelId = null,Object? topic = freezed,Object? isArchived = null,Object? archivedAt = freezed,Object? createdAt = null,}) {
  return _then(_TextChannel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as int,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,archivedAt: freezed == archivedAt ? _self.archivedAt : archivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
