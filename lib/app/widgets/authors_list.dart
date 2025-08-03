import 'package:audiobooks/app/bloc/app_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthorsList extends StatelessWidget {
  const AuthorsList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppBloc, AppState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Text('Authors (${state.authors.length})'),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              itemCount: state.authors.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(state.authors[index].name),
                  subtitle: Text(state.authors[index].path),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
