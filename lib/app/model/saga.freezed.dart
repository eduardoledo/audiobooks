// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saga.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Saga {

 String get name; String get path; String get cover; Duration get duration;
/// Create a copy of Saga
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SagaCopyWith<Saga> get copyWith => _$SagaCopyWithImpl<Saga>(this as Saga, _$identity);

  /// Serializes this Saga to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Saga&&(identical(other.name, name) || other.name == name)&&(identical(other.path, path) || other.path == path)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.duration, duration) || other.duration == duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,path,cover,duration);

@override
String toString() {
  return 'Saga(name: $name, path: $path, cover: $cover, duration: $duration)';
}


}

/// @nodoc
abstract mixin class $SagaCopyWith<$Res>  {
  factory $SagaCopyWith(Saga value, $Res Function(Saga) _then) = _$SagaCopyWithImpl;
@useResult
$Res call({
 String name, String path, String cover, Duration duration
});




}
/// @nodoc
class _$SagaCopyWithImpl<$Res>
    implements $SagaCopyWith<$Res> {
  _$SagaCopyWithImpl(this._self, this._then);

  final Saga _self;
  final $Res Function(Saga) _then;

/// Create a copy of Saga
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? path = null,Object? cover = null,Object? duration = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _Saga extends Saga {
  const _Saga({required this.name, this.path = '', this.cover = '', this.duration = Duration.zero}): super._();
  factory _Saga.fromJson(Map<String, dynamic> json) => _$SagaFromJson(json);

@override final  String name;
@override@JsonKey() final  String path;
@override@JsonKey() final  String cover;
@override@JsonKey() final  Duration duration;

/// Create a copy of Saga
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SagaCopyWith<_Saga> get copyWith => __$SagaCopyWithImpl<_Saga>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SagaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Saga&&(identical(other.name, name) || other.name == name)&&(identical(other.path, path) || other.path == path)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.duration, duration) || other.duration == duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,path,cover,duration);

@override
String toString() {
  return 'Saga(name: $name, path: $path, cover: $cover, duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$SagaCopyWith<$Res> implements $SagaCopyWith<$Res> {
  factory _$SagaCopyWith(_Saga value, $Res Function(_Saga) _then) = __$SagaCopyWithImpl;
@override @useResult
$Res call({
 String name, String path, String cover, Duration duration
});




}
/// @nodoc
class __$SagaCopyWithImpl<$Res>
    implements _$SagaCopyWith<$Res> {
  __$SagaCopyWithImpl(this._self, this._then);

  final _Saga _self;
  final $Res Function(_Saga) _then;

/// Create a copy of Saga
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? path = null,Object? cover = null,Object? duration = null,}) {
  return _then(_Saga(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

// dart format on
