// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Sync {

 int get id; String get name; DateTime get lastSync; bool get isSyned; String get status;
/// Create a copy of Sync
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncCopyWith<Sync> get copyWith => _$SyncCopyWithImpl<Sync>(this as Sync, _$identity);

  /// Serializes this Sync to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Sync&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.lastSync, lastSync) || other.lastSync == lastSync)&&(identical(other.isSyned, isSyned) || other.isSyned == isSyned)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,lastSync,isSyned,status);

@override
String toString() {
  return 'Sync(id: $id, name: $name, lastSync: $lastSync, isSyned: $isSyned, status: $status)';
}


}

/// @nodoc
abstract mixin class $SyncCopyWith<$Res>  {
  factory $SyncCopyWith(Sync value, $Res Function(Sync) _then) = _$SyncCopyWithImpl;
@useResult
$Res call({
 int id, String name, DateTime lastSync, bool isSyned, String status
});




}
/// @nodoc
class _$SyncCopyWithImpl<$Res>
    implements $SyncCopyWith<$Res> {
  _$SyncCopyWithImpl(this._self, this._then);

  final Sync _self;
  final $Res Function(Sync) _then;

/// Create a copy of Sync
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? lastSync = null,Object? isSyned = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lastSync: null == lastSync ? _self.lastSync : lastSync // ignore: cast_nullable_to_non_nullable
as DateTime,isSyned: null == isSyned ? _self.isSyned : isSyned // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Sync].
extension SyncPatterns on Sync {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Sync value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Sync() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Sync value)  $default,){
final _that = this;
switch (_that) {
case _Sync():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Sync value)?  $default,){
final _that = this;
switch (_that) {
case _Sync() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  DateTime lastSync,  bool isSyned,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Sync() when $default != null:
return $default(_that.id,_that.name,_that.lastSync,_that.isSyned,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  DateTime lastSync,  bool isSyned,  String status)  $default,) {final _that = this;
switch (_that) {
case _Sync():
return $default(_that.id,_that.name,_that.lastSync,_that.isSyned,_that.status);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  DateTime lastSync,  bool isSyned,  String status)?  $default,) {final _that = this;
switch (_that) {
case _Sync() when $default != null:
return $default(_that.id,_that.name,_that.lastSync,_that.isSyned,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Sync implements Sync {
  const _Sync({required this.id, required this.name, required this.lastSync, required this.isSyned, required this.status});
  factory _Sync.fromJson(Map<String, dynamic> json) => _$SyncFromJson(json);

@override final  int id;
@override final  String name;
@override final  DateTime lastSync;
@override final  bool isSyned;
@override final  String status;

/// Create a copy of Sync
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncCopyWith<_Sync> get copyWith => __$SyncCopyWithImpl<_Sync>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Sync&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.lastSync, lastSync) || other.lastSync == lastSync)&&(identical(other.isSyned, isSyned) || other.isSyned == isSyned)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,lastSync,isSyned,status);

@override
String toString() {
  return 'Sync(id: $id, name: $name, lastSync: $lastSync, isSyned: $isSyned, status: $status)';
}


}

/// @nodoc
abstract mixin class _$SyncCopyWith<$Res> implements $SyncCopyWith<$Res> {
  factory _$SyncCopyWith(_Sync value, $Res Function(_Sync) _then) = __$SyncCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, DateTime lastSync, bool isSyned, String status
});




}
/// @nodoc
class __$SyncCopyWithImpl<$Res>
    implements _$SyncCopyWith<$Res> {
  __$SyncCopyWithImpl(this._self, this._then);

  final _Sync _self;
  final $Res Function(_Sync) _then;

/// Create a copy of Sync
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? lastSync = null,Object? isSyned = null,Object? status = null,}) {
  return _then(_Sync(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lastSync: null == lastSync ? _self.lastSync : lastSync // ignore: cast_nullable_to_non_nullable
as DateTime,isSyned: null == isSyned ? _self.isSyned : isSyned // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
