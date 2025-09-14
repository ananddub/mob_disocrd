// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelMember {

 int get id; int get channelId; int get userId; String get role; DateTime get joinedAt;
/// Create a copy of ChannelMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelMemberCopyWith<ChannelMember> get copyWith => _$ChannelMemberCopyWithImpl<ChannelMember>(this as ChannelMember, _$identity);

  /// Serializes this ChannelMember to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelMember&&(identical(other.id, id) || other.id == id)&&(identical(other.channelId, channelId) || other.channelId == channelId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.role, role) || other.role == role)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,channelId,userId,role,joinedAt);

@override
String toString() {
  return 'ChannelMember(id: $id, channelId: $channelId, userId: $userId, role: $role, joinedAt: $joinedAt)';
}


}

/// @nodoc
abstract mixin class $ChannelMemberCopyWith<$Res>  {
  factory $ChannelMemberCopyWith(ChannelMember value, $Res Function(ChannelMember) _then) = _$ChannelMemberCopyWithImpl;
@useResult
$Res call({
 int id, int channelId, int userId, String role, DateTime joinedAt
});




}
/// @nodoc
class _$ChannelMemberCopyWithImpl<$Res>
    implements $ChannelMemberCopyWith<$Res> {
  _$ChannelMemberCopyWithImpl(this._self, this._then);

  final ChannelMember _self;
  final $Res Function(ChannelMember) _then;

/// Create a copy of ChannelMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? channelId = null,Object? userId = null,Object? role = null,Object? joinedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,joinedAt: null == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelMember].
extension ChannelMemberPatterns on ChannelMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelMember value)  $default,){
final _that = this;
switch (_that) {
case _ChannelMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelMember value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int channelId,  int userId,  String role,  DateTime joinedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelMember() when $default != null:
return $default(_that.id,_that.channelId,_that.userId,_that.role,_that.joinedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int channelId,  int userId,  String role,  DateTime joinedAt)  $default,) {final _that = this;
switch (_that) {
case _ChannelMember():
return $default(_that.id,_that.channelId,_that.userId,_that.role,_that.joinedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int channelId,  int userId,  String role,  DateTime joinedAt)?  $default,) {final _that = this;
switch (_that) {
case _ChannelMember() when $default != null:
return $default(_that.id,_that.channelId,_that.userId,_that.role,_that.joinedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChannelMember implements ChannelMember {
  const _ChannelMember({required this.id, required this.channelId, required this.userId, required this.role, required this.joinedAt});
  factory _ChannelMember.fromJson(Map<String, dynamic> json) => _$ChannelMemberFromJson(json);

@override final  int id;
@override final  int channelId;
@override final  int userId;
@override final  String role;
@override final  DateTime joinedAt;

/// Create a copy of ChannelMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelMemberCopyWith<_ChannelMember> get copyWith => __$ChannelMemberCopyWithImpl<_ChannelMember>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChannelMemberToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelMember&&(identical(other.id, id) || other.id == id)&&(identical(other.channelId, channelId) || other.channelId == channelId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.role, role) || other.role == role)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,channelId,userId,role,joinedAt);

@override
String toString() {
  return 'ChannelMember(id: $id, channelId: $channelId, userId: $userId, role: $role, joinedAt: $joinedAt)';
}


}

/// @nodoc
abstract mixin class _$ChannelMemberCopyWith<$Res> implements $ChannelMemberCopyWith<$Res> {
  factory _$ChannelMemberCopyWith(_ChannelMember value, $Res Function(_ChannelMember) _then) = __$ChannelMemberCopyWithImpl;
@override @useResult
$Res call({
 int id, int channelId, int userId, String role, DateTime joinedAt
});




}
/// @nodoc
class __$ChannelMemberCopyWithImpl<$Res>
    implements _$ChannelMemberCopyWith<$Res> {
  __$ChannelMemberCopyWithImpl(this._self, this._then);

  final _ChannelMember _self;
  final $Res Function(_ChannelMember) _then;

/// Create a copy of ChannelMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? channelId = null,Object? userId = null,Object? role = null,Object? joinedAt = null,}) {
  return _then(_ChannelMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,joinedAt: null == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
