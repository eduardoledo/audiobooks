// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saga.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Saga _$SagaFromJson(Map<String, dynamic> json) => _Saga(
  name: json['name'] as String,
  path: json['path'] as String? ?? '',
  cover: json['cover'] as String? ?? '',
  duration:
      json['duration'] == null
          ? Duration.zero
          : Duration(microseconds: (json['duration'] as num).toInt()),
);

Map<String, dynamic> _$SagaToJson(_Saga instance) => <String, dynamic>{
  'name': instance.name,
  'path': instance.path,
  'cover': instance.cover,
  'duration': instance.duration.inMicroseconds,
};
