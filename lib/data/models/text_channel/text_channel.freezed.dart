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

 int? get id; int get group_id; String? get topic; int get isArchived; DateTime? get archived_at; DateTime get created_at;
/// Create a copy of TextChannel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TextChannelCopyWith<TextChannel> get copyWith => _$TextChannelCopyWithImpl<TextChannel>(this as TextChannel, _$identity);

  /// Serializes this TextChannel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TextChannel&&(identical(other.id, id) || other.id == id)&&(identical(other.group_id, group_id) || other.group_id == group_id)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.archived_at, archived_at) || other.archived_at == archived_at)&&(identical(other.created_at, created_at) || other.created_at == created_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,group_id,topic,isArchived,archived_at,created_at);

@override
String toString() {
  return 'TextChannel(id: $id, group_id: $group_id, topic: $topic, isArchived: $isArchived, archived_at: $archived_at, created_at: $created_at)';
}


}

/// @nodoc
abstract mixin class $TextChannelCopyWith<$Res>  {
  factory $TextChannelCopyWith(TextChannel value, $Res Function(TextChannel) _then) = _$TextChannelCopyWithImpl;
@useResult
$Res call({
 int? id, int group_id, String? topic, int isArchived, DateTime? archived_at, DateTime created_at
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? group_id = null,Object? topic = freezed,Object? isArchived = null,Object? archived_at = freezed,Object? created_at = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,group_id: null == group_id ? _self.group_id : group_id // ignore: cast_nullable_to_non_nullable
as int,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as int,archived_at: freezed == archived_at ? _self.archived_at : archived_at // ignore: cast_nullable_to_non_nullable
as DateTime?,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  int group_id,  String? topic,  int isArchived,  DateTime? archived_at,  DateTime created_at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TextChannel() when $default != null:
return $default(_that.id,_that.group_id,_that.topic,_that.isArchived,_that.archived_at,_that.created_at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  int group_id,  String? topic,  int isArchived,  DateTime? archived_at,  DateTime created_at)  $default,) {final _that = this;
switch (_that) {
case _TextChannel():
return $default(_that.id,_that.group_id,_that.topic,_that.isArchived,_that.archived_at,_that.created_at);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  int group_id,  String? topic,  int isArchived,  DateTime? archived_at,  DateTime created_at)?  $default,) {final _that = this;
switch (_that) {
case _TextChannel() when $default != null:
return $default(_that.id,_that.group_id,_that.topic,_that.isArchived,_that.archived_at,_that.created_at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TextChannel implements TextChannel {
  const _TextChannel({this.id, required this.group_id, this.topic, this.isArchived = 0, this.archived_at, required this.created_at});
  factory _TextChannel.fromJson(Map<String, dynamic> json) => _$TextChannelFromJson(json);

@override final  int? id;
@override final  int group_id;
@override final  String? topic;
@override@JsonKey() final  int isArchived;
@override final  DateTime? archived_at;
@override final  DateTime created_at;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TextChannel&&(identical(other.id, id) || other.id == id)&&(identical(other.group_id, group_id) || other.group_id == group_id)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.archived_at, archived_at) || other.archived_at == archived_at)&&(identical(other.created_at, created_at) || other.created_at == created_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,group_id,topic,isArchived,archived_at,created_at);

@override
String toString() {
  return 'TextChannel(id: $id, group_id: $group_id, topic: $topic, isArchived: $isArchived, archived_at: $archived_at, created_at: $created_at)';
}


}

/// @nodoc
abstract mixin class _$TextChannelCopyWith<$Res> implements $TextChannelCopyWith<$Res> {
  factory _$TextChannelCopyWith(_TextChannel value, $Res Function(_TextChannel) _then) = __$TextChannelCopyWithImpl;
@override @useResult
$Res call({
 int? id, int group_id, String? topic, int isArchived, DateTime? archived_at, DateTime created_at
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? group_id = null,Object? topic = freezed,Object? isArchived = null,Object? archived_at = freezed,Object? created_at = null,}) {
  return _then(_TextChannel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,group_id: null == group_id ? _self.group_id : group_id // ignore: cast_nullable_to_non_nullable
as int,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as int,archived_at: freezed == archived_at ? _self.archived_at : archived_at // ignore: cast_nullable_to_non_nullable
as DateTime?,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
