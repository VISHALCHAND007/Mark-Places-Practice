import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final colorScheme = ColorScheme.fromSeed(
  brightness: .dark,
  surface: const Color.fromARGB(255, 56, 49, 66),
  seedColor: const Color.fromARGB(255, 102, 6, 247),
);

final theme = ThemeData.dark().copyWith(
  scaffoldBackgroundColor: colorScheme.surface,
  colorScheme: colorScheme,
  textTheme: GoogleFonts.ubuntuCondensedTextTheme(ThemeData.dark().textTheme),
);
