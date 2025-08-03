import 'package:audiobooks/app/bloc/app_bloc.dart';
import 'package:audiobooks/app/player_page.dart';
import 'package:audiobooks/app/widgets/authors_list.dart';
import 'package:audiobooks/app/widgets/scan_base_dir.dart';
import 'package:audiobooks/config/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppBloc, AppState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Audiobooks Player'),
            actions: [
              IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
            ],
          ),
          body: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: selectBody(context),
          ),
        );
      },
    );
  }

  Widget _buildDefault(BuildContext context, AppState state) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text('Welcome to the Audiobooks Player!'),
        ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const PlayerPage()),
            );
          },
          child: const Text('Go to Player Page'),
        ),
        Text(state.baseDirectory ?? 'No directory selected'),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () async {
            sl<AppBloc>().add(AppEvent.showBrowseDialog(context));
          },
          child: Text('Open File Manager'),
        ),
      ],
    );
  }

  Widget buildLoading() {
    return const Center(child: CircularProgressIndicator());
  }

  Widget selectBody(BuildContext context) {
    return BlocBuilder<AppBloc, AppState>(
      builder: (context, state) {
        if (state.showScanningDialog) {
          return const ScanBaseDir();
        }
        if (state.isLoading) {
          return buildLoading();
        }
        if (state.isError) {
          return const Center(child: Text('Error loading data'));
        }
        if (state.authors.isNotEmpty) {
          return AuthorsList();
        }
        return _buildDefault(context, state);
      },
    );
  }
}
