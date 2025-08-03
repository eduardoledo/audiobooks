import 'package:audiobooks/app/model/author.dart';
import 'package:audiobooks/app/model/saga.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'book.freezed.dart';
part 'book.g.dart';

@freezed
abstract class Book with _$Book {
  const Book._();
  const factory Book({
    required String title,
    required String path,
    required Author? author,
    required List<Saga>? sagas,
    @Default('') String cover,
    @Default(Duration.zero) Duration duration,
  }) = _Book;

  factory Book.fromJson(Map<String, dynamic> json) => _$BookFromJson(json);
}
