import 'package:clot/core/app/bloc/theme_bloc/theme_state.dart';
import 'package:clot/core/app/cache/cache_helper.dart';
import 'package:clot/core/app/injections/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<ThemeState> {
  late ThemeMode _themeMode;

  ThemeCubit()
    : super(ThemeInitial(themeMode: sl<CacheHelper>().getThemeMode())) {
    _themeMode = sl<CacheHelper>().getThemeMode();
  }

  ThemeMode get themeMode => _themeMode;

  void setThemeMode(ThemeMode themeMode) {
    _themeMode = themeMode;
    sl<CacheHelper>().cacheThemeMode(themeMode);
    emit(ThemeLoaded(themeMode: themeMode));
  }
}
