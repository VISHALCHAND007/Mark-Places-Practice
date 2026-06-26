import 'package:flutter/material.dart';

class NoPlacesFound extends StatelessWidget {
  const NoPlacesFound({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Text(
        'No favourite found, try adding some!',
        style: theme.textTheme.titleLarge,
      ),
    );
  }
}
