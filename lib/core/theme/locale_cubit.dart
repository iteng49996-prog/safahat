import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:safahat/core/localization/tr.dart';
import 'package:safahat/core/prefs/locale_prefs.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(super.initial);

  Future<void> setCode(String code) async {
    // منحفظ أول، لأنه طلبات السيرفر بتقرأ اللغة من التخزين
    await LocalePrefs.saveCode(code);
    setAppLanguage(code);
    emit(Locale(code));
  }
}
