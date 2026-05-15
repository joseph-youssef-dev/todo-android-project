import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SettingsState extends Equatable {
  final ThemeMode themeMode;
  final double fontSize;
  final Color primaryColor;

  const SettingsState({
    required this.themeMode,
    required this.fontSize,
    required this.primaryColor,
  });

  SettingsState copyWith({
    ThemeMode? themeMode,
    double? fontSize,
    Color? primaryColor,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      fontSize: fontSize ?? this.fontSize,
      primaryColor: primaryColor ?? this.primaryColor,
    );
  }

  @override
  List<Object?> get props => [themeMode, fontSize, primaryColor];
}
