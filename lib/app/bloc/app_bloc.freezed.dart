// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppState {

 String? get baseDirectory; bool get isLoading; bool get isError; bool get isSuccess; bool get isLoggedIn; bool get isFirstTime; bool get showScanningDialog; List<File> get files; List<Directory> get directories; List<Author> get authors; List<Book> get books; List<Saga> get sagas;
/// Create a copy of AppState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppStateCopyWith<AppState> get copyWith => _$AppStateCopyWithImpl<AppState>(this as AppState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppState&&(identical(other.baseDirectory, baseDirectory) || other.baseDirectory == baseDirectory)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isError, isError) || other.isError == isError)&&(identical(other.isSuccess, isSuccess) || other.isSuccess == isSuccess)&&(identical(other.isLoggedIn, isLoggedIn) || other.isLoggedIn == isLoggedIn)&&(identical(other.isFirstTime, isFirstTime) || other.isFirstTime == isFirstTime)&&(identical(other.showScanningDialog, showScanningDialog) || other.showScanningDialog == showScanningDialog)&&const DeepCollectionEquality().equals(other.files, files)&&const DeepCollectionEquality().equals(other.directories, directories)&&const DeepCollectionEquality().equals(other.authors, authors)&&const DeepCollectionEquality().equals(other.books, books)&&const DeepCollectionEquality().equals(other.sagas, sagas));
}


@override
int get hashCode => Object.hash(runtimeType,baseDirectory,isLoading,isError,isSuccess,isLoggedIn,isFirstTime,showScanningDialog,const DeepCollectionEquality().hash(files),const DeepCollectionEquality().hash(directories),const DeepCollectionEquality().hash(authors),const DeepCollectionEquality().hash(books),const DeepCollectionEquality().hash(sagas));

@override
String toString() {
  return 'AppState(baseDirectory: $baseDirectory, isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, isLoggedIn: $isLoggedIn, isFirstTime: $isFirstTime, showScanningDialog: $showScanningDialog, files: $files, directories: $directories, authors: $authors, books: $books, sagas: $sagas)';
}


}

/// @nodoc
abstract mixin class $AppStateCopyWith<$Res>  {
  factory $AppStateCopyWith(AppState value, $Res Function(AppState) _then) = _$AppStateCopyWithImpl;
@useResult
$Res call({
 String? baseDirectory, bool isLoading, bool isError, bool isSuccess, bool isLoggedIn, bool isFirstTime, bool showScanningDialog, List<File> files, List<Directory> directories, List<Author> authors, List<Book> books, List<Saga> sagas
});




}
/// @nodoc
class _$AppStateCopyWithImpl<$Res>
    implements $AppStateCopyWith<$Res> {
  _$AppStateCopyWithImpl(this._self, this._then);

  final AppState _self;
  final $Res Function(AppState) _then;

/// Create a copy of AppState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseDirectory = freezed,Object? isLoading = null,Object? isError = null,Object? isSuccess = null,Object? isLoggedIn = null,Object? isFirstTime = null,Object? showScanningDialog = null,Object? files = null,Object? directories = null,Object? authors = null,Object? books = null,Object? sagas = null,}) {
  return _then(_self.copyWith(
baseDirectory: freezed == baseDirectory ? _self.baseDirectory : baseDirectory // ignore: cast_nullable_to_non_nullable
as String?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isError: null == isError ? _self.isError : isError // ignore: cast_nullable_to_non_nullable
as bool,isSuccess: null == isSuccess ? _self.isSuccess : isSuccess // ignore: cast_nullable_to_non_nullable
as bool,isLoggedIn: null == isLoggedIn ? _self.isLoggedIn : isLoggedIn // ignore: cast_nullable_to_non_nullable
as bool,isFirstTime: null == isFirstTime ? _self.isFirstTime : isFirstTime // ignore: cast_nullable_to_non_nullable
as bool,showScanningDialog: null == showScanningDialog ? _self.showScanningDialog : showScanningDialog // ignore: cast_nullable_to_non_nullable
as bool,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<File>,directories: null == directories ? _self.directories : directories // ignore: cast_nullable_to_non_nullable
as List<Directory>,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<Author>,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<Book>,sagas: null == sagas ? _self.sagas : sagas // ignore: cast_nullable_to_non_nullable
as List<Saga>,
  ));
}

}


/// @nodoc


class _AppState extends AppState {
  const _AppState({this.baseDirectory = null, this.isLoading = false, this.isError = false, this.isSuccess = false, this.isLoggedIn = false, this.isFirstTime = false, this.showScanningDialog = false, final  List<File> files = const [], final  List<Directory> directories = const [], final  List<Author> authors = const [], final  List<Book> books = const [], final  List<Saga> sagas = const []}): _files = files,_directories = directories,_authors = authors,_books = books,_sagas = sagas,super._();
  

@override@JsonKey() final  String? baseDirectory;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isError;
@override@JsonKey() final  bool isSuccess;
@override@JsonKey() final  bool isLoggedIn;
@override@JsonKey() final  bool isFirstTime;
@override@JsonKey() final  bool showScanningDialog;
 final  List<File> _files;
@override@JsonKey() List<File> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}

 final  List<Directory> _directories;
@override@JsonKey() List<Directory> get directories {
  if (_directories is EqualUnmodifiableListView) return _directories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_directories);
}

 final  List<Author> _authors;
@override@JsonKey() List<Author> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

 final  List<Book> _books;
@override@JsonKey() List<Book> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}

 final  List<Saga> _sagas;
@override@JsonKey() List<Saga> get sagas {
  if (_sagas is EqualUnmodifiableListView) return _sagas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sagas);
}


/// Create a copy of AppState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppStateCopyWith<_AppState> get copyWith => __$AppStateCopyWithImpl<_AppState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppState&&(identical(other.baseDirectory, baseDirectory) || other.baseDirectory == baseDirectory)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isError, isError) || other.isError == isError)&&(identical(other.isSuccess, isSuccess) || other.isSuccess == isSuccess)&&(identical(other.isLoggedIn, isLoggedIn) || other.isLoggedIn == isLoggedIn)&&(identical(other.isFirstTime, isFirstTime) || other.isFirstTime == isFirstTime)&&(identical(other.showScanningDialog, showScanningDialog) || other.showScanningDialog == showScanningDialog)&&const DeepCollectionEquality().equals(other._files, _files)&&const DeepCollectionEquality().equals(other._directories, _directories)&&const DeepCollectionEquality().equals(other._authors, _authors)&&const DeepCollectionEquality().equals(other._books, _books)&&const DeepCollectionEquality().equals(other._sagas, _sagas));
}


@override
int get hashCode => Object.hash(runtimeType,baseDirectory,isLoading,isError,isSuccess,isLoggedIn,isFirstTime,showScanningDialog,const DeepCollectionEquality().hash(_files),const DeepCollectionEquality().hash(_directories),const DeepCollectionEquality().hash(_authors),const DeepCollectionEquality().hash(_books),const DeepCollectionEquality().hash(_sagas));

@override
String toString() {
  return 'AppState(baseDirectory: $baseDirectory, isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, isLoggedIn: $isLoggedIn, isFirstTime: $isFirstTime, showScanningDialog: $showScanningDialog, files: $files, directories: $directories, authors: $authors, books: $books, sagas: $sagas)';
}


}

/// @nodoc
abstract mixin class _$AppStateCopyWith<$Res> implements $AppStateCopyWith<$Res> {
  factory _$AppStateCopyWith(_AppState value, $Res Function(_AppState) _then) = __$AppStateCopyWithImpl;
@override @useResult
$Res call({
 String? baseDirectory, bool isLoading, bool isError, bool isSuccess, bool isLoggedIn, bool isFirstTime, bool showScanningDialog, List<File> files, List<Directory> directories, List<Author> authors, List<Book> books, List<Saga> sagas
});




}
/// @nodoc
class __$AppStateCopyWithImpl<$Res>
    implements _$AppStateCopyWith<$Res> {
  __$AppStateCopyWithImpl(this._self, this._then);

  final _AppState _self;
  final $Res Function(_AppState) _then;

/// Create a copy of AppState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseDirectory = freezed,Object? isLoading = null,Object? isError = null,Object? isSuccess = null,Object? isLoggedIn = null,Object? isFirstTime = null,Object? showScanningDialog = null,Object? files = null,Object? directories = null,Object? authors = null,Object? books = null,Object? sagas = null,}) {
  return _then(_AppState(
baseDirectory: freezed == baseDirectory ? _self.baseDirectory : baseDirectory // ignore: cast_nullable_to_non_nullable
as String?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isError: null == isError ? _self.isError : isError // ignore: cast_nullable_to_non_nullable
as bool,isSuccess: null == isSuccess ? _self.isSuccess : isSuccess // ignore: cast_nullable_to_non_nullable
as bool,isLoggedIn: null == isLoggedIn ? _self.isLoggedIn : isLoggedIn // ignore: cast_nullable_to_non_nullable
as bool,isFirstTime: null == isFirstTime ? _self.isFirstTime : isFirstTime // ignore: cast_nullable_to_non_nullable
as bool,showScanningDialog: null == showScanningDialog ? _self.showScanningDialog : showScanningDialog // ignore: cast_nullable_to_non_nullable
as bool,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<File>,directories: null == directories ? _self._directories : directories // ignore: cast_nullable_to_non_nullable
as List<Directory>,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<Author>,books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<Book>,sagas: null == sagas ? _self._sagas : sagas // ignore: cast_nullable_to_non_nullable
as List<Saga>,
  ));
}


}

/// @nodoc
mixin _$AppEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppEvent()';
}


}

/// @nodoc
class $AppEventCopyWith<$Res>  {
$AppEventCopyWith(AppEvent _, $Res Function(AppEvent) __);
}


/// @nodoc


class _AppEvent_Init implements AppEvent {
  const _AppEvent_Init(this.context);
  

 final  BuildContext context;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppEvent_InitCopyWith<_AppEvent_Init> get copyWith => __$AppEvent_InitCopyWithImpl<_AppEvent_Init>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppEvent_Init&&(identical(other.context, context) || other.context == context));
}


@override
int get hashCode => Object.hash(runtimeType,context);

@override
String toString() {
  return 'AppEvent.init(context: $context)';
}


}

/// @nodoc
abstract mixin class _$AppEvent_InitCopyWith<$Res> implements $AppEventCopyWith<$Res> {
  factory _$AppEvent_InitCopyWith(_AppEvent_Init value, $Res Function(_AppEvent_Init) _then) = __$AppEvent_InitCopyWithImpl;
@useResult
$Res call({
 BuildContext context
});




}
/// @nodoc
class __$AppEvent_InitCopyWithImpl<$Res>
    implements _$AppEvent_InitCopyWith<$Res> {
  __$AppEvent_InitCopyWithImpl(this._self, this._then);

  final _AppEvent_Init _self;
  final $Res Function(_AppEvent_Init) _then;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? context = null,}) {
  return _then(_AppEvent_Init(
null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as BuildContext,
  ));
}


}

/// @nodoc


class _AppEvent_Login implements AppEvent {
  const _AppEvent_Login();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppEvent_Login);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppEvent.login()';
}


}




/// @nodoc


class _AppEvent_Logout implements AppEvent {
  const _AppEvent_Logout();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppEvent_Logout);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppEvent.logout()';
}


}




/// @nodoc


class _AppEvent_ShowBrowseDialog implements AppEvent {
  const _AppEvent_ShowBrowseDialog(this.context);
  

 final  BuildContext context;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppEvent_ShowBrowseDialogCopyWith<_AppEvent_ShowBrowseDialog> get copyWith => __$AppEvent_ShowBrowseDialogCopyWithImpl<_AppEvent_ShowBrowseDialog>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppEvent_ShowBrowseDialog&&(identical(other.context, context) || other.context == context));
}


@override
int get hashCode => Object.hash(runtimeType,context);

@override
String toString() {
  return 'AppEvent.showBrowseDialog(context: $context)';
}


}

/// @nodoc
abstract mixin class _$AppEvent_ShowBrowseDialogCopyWith<$Res> implements $AppEventCopyWith<$Res> {
  factory _$AppEvent_ShowBrowseDialogCopyWith(_AppEvent_ShowBrowseDialog value, $Res Function(_AppEvent_ShowBrowseDialog) _then) = __$AppEvent_ShowBrowseDialogCopyWithImpl;
@useResult
$Res call({
 BuildContext context
});




}
/// @nodoc
class __$AppEvent_ShowBrowseDialogCopyWithImpl<$Res>
    implements _$AppEvent_ShowBrowseDialogCopyWith<$Res> {
  __$AppEvent_ShowBrowseDialogCopyWithImpl(this._self, this._then);

  final _AppEvent_ShowBrowseDialog _self;
  final $Res Function(_AppEvent_ShowBrowseDialog) _then;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? context = null,}) {
  return _then(_AppEvent_ShowBrowseDialog(
null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as BuildContext,
  ));
}


}

/// @nodoc


class _AppEvent_SetBaseDirectory implements AppEvent {
  const _AppEvent_SetBaseDirectory(this.baseDirectory);
  

 final  String baseDirectory;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppEvent_SetBaseDirectoryCopyWith<_AppEvent_SetBaseDirectory> get copyWith => __$AppEvent_SetBaseDirectoryCopyWithImpl<_AppEvent_SetBaseDirectory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppEvent_SetBaseDirectory&&(identical(other.baseDirectory, baseDirectory) || other.baseDirectory == baseDirectory));
}


@override
int get hashCode => Object.hash(runtimeType,baseDirectory);

@override
String toString() {
  return 'AppEvent.setBaseDirectory(baseDirectory: $baseDirectory)';
}


}

/// @nodoc
abstract mixin class _$AppEvent_SetBaseDirectoryCopyWith<$Res> implements $AppEventCopyWith<$Res> {
  factory _$AppEvent_SetBaseDirectoryCopyWith(_AppEvent_SetBaseDirectory value, $Res Function(_AppEvent_SetBaseDirectory) _then) = __$AppEvent_SetBaseDirectoryCopyWithImpl;
@useResult
$Res call({
 String baseDirectory
});




}
/// @nodoc
class __$AppEvent_SetBaseDirectoryCopyWithImpl<$Res>
    implements _$AppEvent_SetBaseDirectoryCopyWith<$Res> {
  __$AppEvent_SetBaseDirectoryCopyWithImpl(this._self, this._then);

  final _AppEvent_SetBaseDirectory _self;
  final $Res Function(_AppEvent_SetBaseDirectory) _then;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? baseDirectory = null,}) {
  return _then(_AppEvent_SetBaseDirectory(
null == baseDirectory ? _self.baseDirectory : baseDirectory // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AppEvent_BrowseBaseDirectory implements AppEvent {
  const _AppEvent_BrowseBaseDirectory();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppEvent_BrowseBaseDirectory);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppEvent.browseBaseDirectory()';
}


}




/// @nodoc


class _AppEvent_AddBook implements AppEvent {
  const _AppEvent_AddBook(final  Map<String, dynamic> book, this.path): _book = book;
  

 final  Map<String, dynamic> _book;
 Map<String, dynamic> get book {
  if (_book is EqualUnmodifiableMapView) return _book;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_book);
}

 final  String path;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppEvent_AddBookCopyWith<_AppEvent_AddBook> get copyWith => __$AppEvent_AddBookCopyWithImpl<_AppEvent_AddBook>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppEvent_AddBook&&const DeepCollectionEquality().equals(other._book, _book)&&(identical(other.path, path) || other.path == path));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_book),path);

@override
String toString() {
  return 'AppEvent.addBook(book: $book, path: $path)';
}


}

/// @nodoc
abstract mixin class _$AppEvent_AddBookCopyWith<$Res> implements $AppEventCopyWith<$Res> {
  factory _$AppEvent_AddBookCopyWith(_AppEvent_AddBook value, $Res Function(_AppEvent_AddBook) _then) = __$AppEvent_AddBookCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> book, String path
});




}
/// @nodoc
class __$AppEvent_AddBookCopyWithImpl<$Res>
    implements _$AppEvent_AddBookCopyWith<$Res> {
  __$AppEvent_AddBookCopyWithImpl(this._self, this._then);

  final _AppEvent_AddBook _self;
  final $Res Function(_AppEvent_AddBook) _then;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? book = null,Object? path = null,}) {
  return _then(_AppEvent_AddBook(
null == book ? _self._book : book // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
