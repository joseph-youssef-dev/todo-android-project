import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/colors/app_colors.dart';
import '../states/settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit()
      : super(const SettingsState(
          themeMode: ThemeMode.light,
          fontSize: 16.0,
          primaryColor: AppColors.primaryGreen,
        ));

  void toggleTheme(bool isDark) {
    emit(state.copyWith(themeMode: isDark ? ThemeMode.dark : ThemeMode.light));
  }

  void setFontSize(double size) {
    emit(state.copyWith(fontSize: size));
  }

  void setPrimaryColor(Color color) {
    emit(state.copyWith(primaryColor: color));
  }
}
