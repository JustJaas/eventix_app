import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ThemeModeNotifier extends Notifier<ThemeMode> {
  static final NotifierProvider<ThemeModeNotifier, ThemeMode> provider =
      NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);

  @override
  ThemeMode build() => ThemeMode.system;

  void setMode(ThemeMode mode) {
    state = mode;
  }
}
