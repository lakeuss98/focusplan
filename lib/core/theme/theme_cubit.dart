import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/theme_service.dart';

part 'theme_cubit.freezed.dart';
part 'theme_state.dart';
class ThemeCubit extends Cubit<ThemeState> {
  final ThemeService _themeService;

  ThemeCubit(this._themeService, bool initialValue)
      : super(ThemeState(isDark: initialValue));

  Future<void> toggleTheme() async {
    final newIsDark = !state.isDark;
    emit(state.copyWith(isDark: newIsDark));
    await _themeService.saveTheme(newIsDark);
  }
}
