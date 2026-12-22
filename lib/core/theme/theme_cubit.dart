import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:safahat/core/prefs/theme_prefs.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(super.initial);

  Future<void> setMode(ThemeMode mode) async {
    emit(mode);                      // الواجهة بتتغير فوراً
    await ThemePrefs.saveMode(mode); // وبعدين نحفظ
  }
}