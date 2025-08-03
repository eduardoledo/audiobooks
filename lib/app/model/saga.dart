import 'package:freezed_annotation/freezed_annotation.dart';
part 'saga.freezed.dart';
part 'saga.g.dart';

@freezed
abstract class Saga with _$Saga {
  const Saga._();
  const factory Saga({
    required String name,
    @Default('') String path,
    @Default('') String cover,
    @Default(Duration.zero) Duration duration,
  }) = _Saga;

  factory Saga.fromJson(Map<String, dynamic> json) => _$SagaFromJson(json);
}
