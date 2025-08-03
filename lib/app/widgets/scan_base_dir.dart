import 'package:audiobooks/app/bloc/app_bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ScanBaseDir extends StatelessWidget {
  const ScanBaseDir({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppBloc, AppState>(
      builder: (context, state) {
        return Column(
          children: [
            const Text('Scanning for audiobooks...'),
            Text('Books found: ${state.books.length}'),
          ],
        );
      },
    );
  }
}
