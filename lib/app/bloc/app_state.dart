part of 'app_bloc.dart';

@freezed
abstract class AppState with _$AppState {
  const AppState._();

  const factory AppState({
    @Default(null) String? baseDirectory,
    @Default(false) bool isLoading,
    @Default(false) bool isError,
    @Default(false) bool isSuccess,
    @Default(false) bool isLoggedIn,
    @Default(false) bool isFirstTime,
    @Default(false) bool showScanningDialog,
    @Default([]) List<File> files,
    @Default([]) List<Directory> directories,
    @Default([]) List<Author> authors,
    @Default([]) List<Book> books,
    @Default([]) List<Saga> sagas,
  }) = _AppState;

  factory AppState.initial() => const AppState();
}
