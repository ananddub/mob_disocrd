// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$User {

 int get id; String get username; String get email; String? get full_name; String? get profile_pic; int get is_main; String? get color_code; String? get background_color; String? get background_pic; String? get bio; DateTime get created_at; DateTime get updated_at;
/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserCopyWith<User> get copyWith => _$UserCopyWithImpl<User>(this as User, _$identity);

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is User&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.full_name, full_name) || other.full_name == full_name)&&(identical(other.profile_pic, profile_pic) || other.profile_pic == profile_pic)&&(identical(other.is_main, is_main) || other.is_main == is_main)&&(identical(other.color_code, color_code) || other.color_code == color_code)&&(identical(other.background_color, background_color) || other.background_color == background_color)&&(identical(other.background_pic, background_pic) || other.background_pic == background_pic)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.created_at, created_at) || other.created_at == created_at)&&(identical(other.updated_at, updated_at) || other.updated_at == updated_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,email,full_name,profile_pic,is_main,color_code,background_color,background_pic,bio,created_at,updated_at);

@override
String toString() {
  return 'User(id: $id, username: $username, email: $email, full_name: $full_name, profile_pic: $profile_pic, is_main: $is_main, color_code: $color_code, background_color: $background_color, background_pic: $background_pic, bio: $bio, created_at: $created_at, updated_at: $updated_at)';
}


}

/// @nodoc
abstract mixin class $UserCopyWith<$Res>  {
  factory $UserCopyWith(User value, $Res Function(User) _then) = _$UserCopyWithImpl;
@useResult
$Res call({
 int id, String username, String email, String? full_name, String? profile_pic, int is_main, String? color_code, String? background_color, String? background_pic, String? bio, DateTime created_at, DateTime updated_at
});




}
/// @nodoc
class _$UserCopyWithImpl<$Res>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._self, this._then);

  final User _self;
  final $Res Function(User) _then;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? email = null,Object? full_name = freezed,Object? profile_pic = freezed,Object? is_main = null,Object? color_code = freezed,Object? background_color = freezed,Object? background_pic = freezed,Object? bio = freezed,Object? created_at = null,Object? updated_at = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,full_name: freezed == full_name ? _self.full_name : full_name // ignore: cast_nullable_to_non_nullable
as String?,profile_pic: freezed == profile_pic ? _self.profile_pic : profile_pic // ignore: cast_nullable_to_non_nullable
as String?,is_main: null == is_main ? _self.is_main : is_main // ignore: cast_nullable_to_non_nullable
as int,color_code: freezed == color_code ? _self.color_code : color_code // ignore: cast_nullable_to_non_nullable
as String?,background_color: freezed == background_color ? _self.background_color : background_color // ignore: cast_nullable_to_non_nullable
as String?,background_pic: freezed == background_pic ? _self.background_pic : background_pic // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,updated_at: null == updated_at ? _self.updated_at : updated_at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [User].
extension UserPatterns on User {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _User value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _User() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _User value)  $default,){
final _that = this;
switch (_that) {
case _User():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _User value)?  $default,){
final _that = this;
switch (_that) {
case _User() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String username,  String email,  String? full_name,  String? profile_pic,  int is_main,  String? color_code,  String? background_color,  String? background_pic,  String? bio,  DateTime created_at,  DateTime updated_at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _User() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.full_name,_that.profile_pic,_that.is_main,_that.color_code,_that.background_color,_that.background_pic,_that.bio,_that.created_at,_that.updated_at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String username,  String email,  String? full_name,  String? profile_pic,  int is_main,  String? color_code,  String? background_color,  String? background_pic,  String? bio,  DateTime created_at,  DateTime updated_at)  $default,) {final _that = this;
switch (_that) {
case _User():
return $default(_that.id,_that.username,_that.email,_that.full_name,_that.profile_pic,_that.is_main,_that.color_code,_that.background_color,_that.background_pic,_that.bio,_that.created_at,_that.updated_at);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String username,  String email,  String? full_name,  String? profile_pic,  int is_main,  String? color_code,  String? background_color,  String? background_pic,  String? bio,  DateTime created_at,  DateTime updated_at)?  $default,) {final _that = this;
switch (_that) {
case _User() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.full_name,_that.profile_pic,_that.is_main,_that.color_code,_that.background_color,_that.background_pic,_that.bio,_that.created_at,_that.updated_at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _User implements User {
  const _User({required this.id, required this.username, required this.email, this.full_name, this.profile_pic, this.is_main = 0, this.color_code, this.background_color, this.background_pic, this.bio, required this.created_at, required this.updated_at});
  factory _User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

@override final  int id;
@override final  String username;
@override final  String email;
@override final  String? full_name;
@override final  String? profile_pic;
@override@JsonKey() final  int is_main;
@override final  String? color_code;
@override final  String? background_color;
@override final  String? background_pic;
@override final  String? bio;
@override final  DateTime created_at;
@override final  DateTime updated_at;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserCopyWith<_User> get copyWith => __$UserCopyWithImpl<_User>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _User&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.full_name, full_name) || other.full_name == full_name)&&(identical(other.profile_pic, profile_pic) || other.profile_pic == profile_pic)&&(identical(other.is_main, is_main) || other.is_main == is_main)&&(identical(other.color_code, color_code) || other.color_code == color_code)&&(identical(other.background_color, background_color) || other.background_color == background_color)&&(identical(other.background_pic, background_pic) || other.background_pic == background_pic)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.created_at, created_at) || other.created_at == created_at)&&(identical(other.updated_at, updated_at) || other.updated_at == updated_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,email,full_name,profile_pic,is_main,color_code,background_color,background_pic,bio,created_at,updated_at);

@override
String toString() {
  return 'User(id: $id, username: $username, email: $email, full_name: $full_name, profile_pic: $profile_pic, is_main: $is_main, color_code: $color_code, background_color: $background_color, background_pic: $background_pic, bio: $bio, created_at: $created_at, updated_at: $updated_at)';
}


}

/// @nodoc
abstract mixin class _$UserCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$UserCopyWith(_User value, $Res Function(_User) _then) = __$UserCopyWithImpl;
@override @useResult
$Res call({
 int id, String username, String email, String? full_name, String? profile_pic, int is_main, String? color_code, String? background_color, String? background_pic, String? bio, DateTime created_at, DateTime updated_at
});




}
/// @nodoc
class __$UserCopyWithImpl<$Res>
    implements _$UserCopyWith<$Res> {
  __$UserCopyWithImpl(this._self, this._then);

  final _User _self;
  final $Res Function(_User) _then;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? email = null,Object? full_name = freezed,Object? profile_pic = freezed,Object? is_main = null,Object? color_code = freezed,Object? background_color = freezed,Object? background_pic = freezed,Object? bio = freezed,Object? created_at = null,Object? updated_at = null,}) {
  return _then(_User(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,full_name: freezed == full_name ? _self.full_name : full_name // ignore: cast_nullable_to_non_nullable
as String?,profile_pic: freezed == profile_pic ? _self.profile_pic : profile_pic // ignore: cast_nullable_to_non_nullable
as String?,is_main: null == is_main ? _self.is_main : is_main // ignore: cast_nullable_to_non_nullable
as int,color_code: freezed == color_code ? _self.color_code : color_code // ignore: cast_nullable_to_non_nullable
as String?,background_color: freezed == background_color ? _self.background_color : background_color // ignore: cast_nullable_to_non_nullable
as String?,background_pic: freezed == background_pic ? _self.background_pic : background_pic // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,updated_at: null == updated_at ? _self.updated_at : updated_at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
