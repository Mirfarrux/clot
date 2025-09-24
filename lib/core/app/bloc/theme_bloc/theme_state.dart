import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

abstract class ThemeState extends Equatable {
  final ThemeMode themeMode;

  const ThemeState({required this.themeMode});
}

class ThemeInitial extends ThemeState {
  const ThemeInitial({required super.themeMode});

  @override
  List<Object?> get props => [themeMode];
}

class ThemeLoaded extends ThemeState {
  const ThemeLoaded({required super.themeMode});

  @override
  List<Object?> get props => [themeMode];
}
