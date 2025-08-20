import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final themeModeProvider = StateNotifierProvider<ThemeController, ThemeMode>(
      (ref) => ThemeController(),
);

class ThemeController extends StateNotifier<ThemeMode> {
  ThemeController() : super(ThemeMode.system) { _load(); }

  Future<void> _load() async {
    final sp = await SharedPreferences.getInstance();
    final v = sp.getString('themeMode');
    if (v == 'dark') state = ThemeMode.dark;
    if (v == 'light') state = ThemeMode.light;
  }

  Future<void> set(ThemeMode mode) async {
    state = mode;
    final sp = await SharedPreferences.getInstance();
    await sp.setString('themeMode', switch (mode) {
      ThemeMode.dark => 'dark',
      ThemeMode.light => 'light',
      _ => 'system',
    });
  }
}
