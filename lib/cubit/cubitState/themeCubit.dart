import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.light);

  void updateTheme(int modeIndex) {
    switch (modeIndex) {
      case 0:
        emit(ThemeMode.light);
        break;
      case 1:
        emit(ThemeMode.dark);
        break;
      case 2:
        emit(ThemeMode.system);
        break;
      default:
        emit(ThemeMode.light);
    }
  }
}