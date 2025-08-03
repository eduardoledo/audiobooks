// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Book _$BookFromJson(Map<String, dynamic> json) => _Book(
  title: json['title'] as String,
  path: json['path'] as String,
  author:
      json['author'] == null
          ? null
          : Author.fromJson(json['author'] as Map<String, dynamic>),
  sagas:
      (json['sagas'] as List<dynamic>?)
          ?.map((e) => Saga.fromJson(e as Map<String, dynamic>))
          .toList(),
  cover: json['cover'] as String? ?? '',
  duration:
      json['duration'] == null
          ? Duration.zero
          : Duration(microseconds: (json['duration'] as num).toInt()),
);

Map<String, dynamic> _$BookToJson(_Book instance) => <String, dynamic>{
  'title': instance.title,
  'path': instance.path,
  'author': instance.author,
  'sagas': instance.sagas,
  'cover': instance.cover,
  'duration': instance.duration.inMicroseconds,
};
