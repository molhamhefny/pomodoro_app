import 'package:flutter/material.dart';
import 'repo.dart';

abstract class AppStyle {
  AppStyle._();

  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: StyleRepo.primary,
      brightness: Brightness.light,
      primary: StyleRepo.primary,
    ),
    scaffoldBackgroundColor: StyleRepo.scaffoldBackground,
    appBarTheme:  AppBarTheme(
      backgroundColor: StyleRepo.scaffoldBackground,
      foregroundColor: StyleRepo.black,
      elevation: 0,
      centerTitle: true,
    ),
  );
}
