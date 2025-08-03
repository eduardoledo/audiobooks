import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:audiobooks/app/model/author.dart';
import 'package:audiobooks/app/model/book.dart';
import 'package:audiobooks/app/model/saga.dart';
import 'package:external_path/external_path.dart';
import 'package:filesystem_picker/filesystem_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:path/path.dart' as path;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'app_state.dart';
part 'app_event.dart';
part 'app_bloc.freezed.dart';

@Singleton(dependsOn: [SharedPreferences])
class AppBloc extends Bloc<AppEvent, AppState> {
  final SharedPreferences sharedPreferences;
  AppBloc(this.sharedPreferences) : super(AppState.initial()) {
    on<_AppEvent_Init>(_init);
    on<_AppEvent_SetBaseDirectory>(_setBaseDirectory);
    on<_AppEvent_BrowseBaseDirectory>(_browseBaseDirectory);
    on<_AppEvent_ShowBrowseDialog>(_showBrowseDialog);
    on<_AppEvent_AddBook>(_addBook);
  }

  FutureOr<void> _setBaseDirectory(
    _AppEvent_SetBaseDirectory event,
    Emitter<AppState> emit,
  ) {
    emit(state.copyWith(baseDirectory: event.baseDirectory));

    sharedPreferences.setString('base_directory', event.baseDirectory);

    add(AppEvent.browseBaseDirectory());
  }

  Future<void> _init(_AppEvent_Init event, Emitter<AppState> emit) async {
    final baseDirectory = sharedPreferences.getString('base_directory');
    if (baseDirectory != null) {
      var status = await Permission.manageExternalStorage.status;
      if (status.isDenied) {
        status = await Permission.manageExternalStorage.request();
        if (status.isDenied) {
          emit(state.copyWith(isError: true));
          return;
        }
      }
      emit(state.copyWith(baseDirectory: baseDirectory));
      add(AppEvent.browseBaseDirectory());
    } else {
      add(AppEvent.showBrowseDialog(event.context));
    }
  }

  Future<void> _browseBaseDirectory(
    _AppEvent_BrowseBaseDirectory event,
    Emitter<AppState> emit,
  ) async {
    emit(state.copyWith(showScanningDialog: true, books: []));
    if (state.baseDirectory?.isNotEmpty ?? false) {
      await _browseDirectory(Directory(state.baseDirectory!), emit);
    }
    emit(state.copyWith(showScanningDialog: false));
  }

  _browseDirectory(Directory directory, Emitter<AppState> emit) async {
    final validExtensions = ['.mp3', '.m4a', '.wav'];
    if (directory.existsSync()) {
      await for (var element in directory.list()) {
        if (element is File) {
          if (element.path.contains('bookdata.json')) {
            final bookData = jsonDecode(element.readAsStringSync());
            add(AppEvent.addBook(bookData, element.path));
            continue;
          }
          final extension = path.extension(element.path);
          if (validExtensions.contains(extension.toLowerCase())) {
            add(
              AppEvent.addBook({
                'path': element.path,
                'title': element.path.split('/').last,
              }, element.path),
            );
            emit(state.copyWith(files: [...state.files, element]));
          }
        } else if (element is Directory) {
          await _browseDirectory(element, emit);
        }
      }
    }
  }

  Future<void> _showBrowseDialog(
    _AppEvent_ShowBrowseDialog event,
    Emitter<AppState> emit,
  ) async {
    var list = (await ExternalPath.getExternalStorageDirectories()) ?? [];

    if (list.isEmpty) {
      return;
    }
    if (event.context.mounted) {
      var directory = await FilesystemPicker.open(
        context: event.context,
        shortcuts:
            list
                .map(
                  (e) => FilesystemPickerShortcut(
                    name:
                        e == '/storage/emulated/0'
                            ? 'Internal Storage'
                            : e.split('/').last,
                    path: Directory(e),
                  ),
                )
                .toList(),
        pickText: "Pick a directory",
        fsType: FilesystemType.folder,
      );
      if (directory != null) {
        add(AppEvent.setBaseDirectory(directory));
      }
    }
  }

  FutureOr<void> _addBook(_AppEvent_AddBook event, Emitter<AppState> emit) {
    final path = event.path.replaceAll('${state.baseDirectory}', '');
    // final data = path.split('/').where((e) => e.isNotEmpty).toList();

    Author? author;
    List<Saga>? sagas;
    author = Author(name: event.book['author'], path: '');
    if (event.book['saga'] != null &&
        List.from(event.book['saga']).isNotEmpty) {
      List<String> sagaNames = List.from(event.book['saga']);
      sagas = sagaNames.map((e) => Saga(name: e, path: '')).toList();
    }
    Book book = Book(
      path: event.book['path'],
      title: event.book['title'],
      author: author,
      sagas: sagas,
    );
    if (!state.authors.any((e) => e.name == author?.name)) {
      emit(state.copyWith(authors: [...state.authors, author]));
    }
    if (sagas != null &&
        !state.sagas.any((e) => sagas!.any((s) => s.name == e.name))) {
      emit(state.copyWith(sagas: [...state.sagas, ...sagas]));
    }
    if (!state.books.contains(book)) {
      emit(state.copyWith(books: [...state.books, book]));
    }
  }
}
