// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voice_channel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VoiceChannel {

 int get id; int get channelId; bool get isActive; DateTime? get startedAt; DateTime? get endedAt; DateTime get createdAt;
/// Create a copy of VoiceChannel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoiceChannelCopyWith<VoiceChannel> get copyWith => _$VoiceChannelCopyWithImpl<VoiceChannel>(this as VoiceChannel, _$identity);

  /// Serializes this VoiceChannel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoiceChannel&&(identical(other.id, id) || other.id == id)&&(identical(other.channelId, channelId) || other.channelId == channelId)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,channelId,isActive,startedAt,endedAt,createdAt);

@override
String toString() {
  return 'VoiceChannel(id: $id, channelId: $channelId, isActive: $isActive, startedAt: $startedAt, endedAt: $endedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $VoiceChannelCopyWith<$Res>  {
  factory $VoiceChannelCopyWith(VoiceChannel value, $Res Function(VoiceChannel) _then) = _$VoiceChannelCopyWithImpl;
@useResult
$Res call({
 int id, int channelId, bool isActive, DateTime? startedAt, DateTime? endedAt, DateTime createdAt
});




}
/// @nodoc
class _$VoiceChannelCopyWithImpl<$Res>
    implements $VoiceChannelCopyWith<$Res> {
  _$VoiceChannelCopyWithImpl(this._self, this._then);

  final VoiceChannel _self;
  final $Res Function(VoiceChannel) _then;

/// Create a copy of VoiceChannel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? channelId = null,Object? isActive = null,Object? startedAt = freezed,Object? endedAt = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [VoiceChannel].
extension VoiceChannelPatterns on VoiceChannel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoiceChannel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoiceChannel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoiceChannel value)  $default,){
final _that = this;
switch (_that) {
case _VoiceChannel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoiceChannel value)?  $default,){
final _that = this;
switch (_that) {
case _VoiceChannel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int channelId,  bool isActive,  DateTime? startedAt,  DateTime? endedAt,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoiceChannel() when $default != null:
return $default(_that.id,_that.channelId,_that.isActive,_that.startedAt,_that.endedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int channelId,  bool isActive,  DateTime? startedAt,  DateTime? endedAt,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _VoiceChannel():
return $default(_that.id,_that.channelId,_that.isActive,_that.startedAt,_that.endedAt,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int channelId,  bool isActive,  DateTime? startedAt,  DateTime? endedAt,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _VoiceChannel() when $default != null:
return $default(_that.id,_that.channelId,_that.isActive,_that.startedAt,_that.endedAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VoiceChannel implements VoiceChannel {
  const _VoiceChannel({required this.id, required this.channelId, this.isActive = false, this.startedAt, this.endedAt, required this.createdAt});
  factory _VoiceChannel.fromJson(Map<String, dynamic> json) => _$VoiceChannelFromJson(json);

@override final  int id;
@override final  int channelId;
@override@JsonKey() final  bool isActive;
@override final  DateTime? startedAt;
@override final  DateTime? endedAt;
@override final  DateTime createdAt;

/// Create a copy of VoiceChannel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoiceChannelCopyWith<_VoiceChannel> get copyWith => __$VoiceChannelCopyWithImpl<_VoiceChannel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VoiceChannelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoiceChannel&&(identical(other.id, id) || other.id == id)&&(identical(other.channelId, channelId) || other.channelId == channelId)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,channelId,isActive,startedAt,endedAt,createdAt);

@override
String toString() {
  return 'VoiceChannel(id: $id, channelId: $channelId, isActive: $isActive, startedAt: $startedAt, endedAt: $endedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$VoiceChannelCopyWith<$Res> implements $VoiceChannelCopyWith<$Res> {
  factory _$VoiceChannelCopyWith(_VoiceChannel value, $Res Function(_VoiceChannel) _then) = __$VoiceChannelCopyWithImpl;
@override @useResult
$Res call({
 int id, int channelId, bool isActive, DateTime? startedAt, DateTime? endedAt, DateTime createdAt
});




}
/// @nodoc
class __$VoiceChannelCopyWithImpl<$Res>
    implements _$VoiceChannelCopyWith<$Res> {
  __$VoiceChannelCopyWithImpl(this._self, this._then);

  final _VoiceChannel _self;
  final $Res Function(_VoiceChannel) _then;

/// Create a copy of VoiceChannel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? channelId = null,Object? isActive = null,Object? startedAt = freezed,Object? endedAt = freezed,Object? createdAt = null,}) {
  return _then(_VoiceChannel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
