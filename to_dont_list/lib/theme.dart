import 'package:flutter/material.dart';

final ColorScheme _scheme = ColorScheme.fromSeed(seedColor: Colors.green);

final ThemeData plantTheme = ThemeData(
  useMaterial3: true,
  colorScheme: _scheme,

  fontFamily: 'Nunito',
  appBarTheme: AppBarTheme(
    backgroundColor: _scheme.primaryContainer,
    foregroundColor: _scheme.onPrimaryContainer,
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontFamily: 'Pacifico',
      fontSize: 28,
      color: _scheme.onPrimaryContainer,
    ),
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: _scheme.primary,
    foregroundColor: _scheme.onPrimary,
  ),
);
