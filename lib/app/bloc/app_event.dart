part of 'app_bloc.dart';

@freezed
class AppEvent with _$AppEvent {
  const factory AppEvent.init(BuildContext context) = _AppEvent_Init;
  const factory AppEvent.login() = _AppEvent_Login;
  const factory AppEvent.logout() = _AppEvent_Logout;
  const factory AppEvent.showBrowseDialog(BuildContext context) =
      _AppEvent_ShowBrowseDialog;
  const factory AppEvent.setBaseDirectory(String baseDirectory) =
      _AppEvent_SetBaseDirectory;
  const factory AppEvent.browseBaseDirectory() = _AppEvent_BrowseBaseDirectory;
  const factory AppEvent.addBook(Map<String, dynamic> book, String path) =
      _AppEvent_AddBook;
}
