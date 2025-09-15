// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TextGroup {

 int? get id; String get channel_id; String? get topic; DateTime get created_at;
/// Create a copy of TextGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TextGroupCopyWith<TextGroup> get copyWith => _$TextGroupCopyWithImpl<TextGroup>(this as TextGroup, _$identity);

  /// Serializes this TextGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TextGroup&&(identical(other.id, id) || other.id == id)&&(identical(other.channel_id, channel_id) || other.channel_id == channel_id)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.created_at, created_at) || other.created_at == created_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,channel_id,topic,created_at);

@override
String toString() {
  return 'TextGroup(id: $id, channel_id: $channel_id, topic: $topic, created_at: $created_at)';
}


}

/// @nodoc
abstract mixin class $TextGroupCopyWith<$Res>  {
  factory $TextGroupCopyWith(TextGroup value, $Res Function(TextGroup) _then) = _$TextGroupCopyWithImpl;
@useResult
$Res call({
 int? id, String channel_id, String? topic, DateTime created_at
});




}
/// @nodoc
class _$TextGroupCopyWithImpl<$Res>
    implements $TextGroupCopyWith<$Res> {
  _$TextGroupCopyWithImpl(this._self, this._then);

  final TextGroup _self;
  final $Res Function(TextGroup) _then;

/// Create a copy of TextGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? channel_id = null,Object? topic = freezed,Object? created_at = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,channel_id: null == channel_id ? _self.channel_id : channel_id // ignore: cast_nullable_to_non_nullable
as String,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [TextGroup].
extension TextGroupPatterns on TextGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TextGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TextGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TextGroup value)  $default,){
final _that = this;
switch (_that) {
case _TextGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TextGroup value)?  $default,){
final _that = this;
switch (_that) {
case _TextGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String channel_id,  String? topic,  DateTime created_at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TextGroup() when $default != null:
return $default(_that.id,_that.channel_id,_that.topic,_that.created_at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String channel_id,  String? topic,  DateTime created_at)  $default,) {final _that = this;
switch (_that) {
case _TextGroup():
return $default(_that.id,_that.channel_id,_that.topic,_that.created_at);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String channel_id,  String? topic,  DateTime created_at)?  $default,) {final _that = this;
switch (_that) {
case _TextGroup() when $default != null:
return $default(_that.id,_that.channel_id,_that.topic,_that.created_at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TextGroup implements TextGroup {
  const _TextGroup({this.id, required this.channel_id, this.topic, required this.created_at});
  factory _TextGroup.fromJson(Map<String, dynamic> json) => _$TextGroupFromJson(json);

@override final  int? id;
@override final  String channel_id;
@override final  String? topic;
@override final  DateTime created_at;

/// Create a copy of TextGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TextGroupCopyWith<_TextGroup> get copyWith => __$TextGroupCopyWithImpl<_TextGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TextGroupToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TextGroup&&(identical(other.id, id) || other.id == id)&&(identical(other.channel_id, channel_id) || other.channel_id == channel_id)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.created_at, created_at) || other.created_at == created_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,channel_id,topic,created_at);

@override
String toString() {
  return 'TextGroup(id: $id, channel_id: $channel_id, topic: $topic, created_at: $created_at)';
}


}

/// @nodoc
abstract mixin class _$TextGroupCopyWith<$Res> implements $TextGroupCopyWith<$Res> {
  factory _$TextGroupCopyWith(_TextGroup value, $Res Function(_TextGroup) _then) = __$TextGroupCopyWithImpl;
@override @useResult
$Res call({
 int? id, String channel_id, String? topic, DateTime created_at
});




}
/// @nodoc
class __$TextGroupCopyWithImpl<$Res>
    implements _$TextGroupCopyWith<$Res> {
  __$TextGroupCopyWithImpl(this._self, this._then);

  final _TextGroup _self;
  final $Res Function(_TextGroup) _then;

/// Create a copy of TextGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? channel_id = null,Object? topic = freezed,Object? created_at = null,}) {
  return _then(_TextGroup(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,channel_id: null == channel_id ? _self.channel_id : channel_id // ignore: cast_nullable_to_non_nullable
as String,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
